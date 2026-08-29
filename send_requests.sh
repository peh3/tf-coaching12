#!/bin/bash

#INVOKE_URL=https://dnakuh8ny5.execute-api.us-east-1.amazonaws.com/
#https://xxxxxxx.amazonaws.com

#INVOKE_URL=$(terraform output -raw invoke_url)
INVOKE_URL=$(terraform output -raw custom_domain_url)

echo "invoke url: $INVOKE_URL"
echo ""
# add movies
echo "> add movies"
for i in $(seq 2001 2005); do
    json="$(jq -n --arg year "$i" --arg title "MovieTitle$i" '{year: $year, title: $title}')"
    curl \
        -X PUT \
        -H "Content-Type: application/json" \
        -d "$json" \
        "$INVOKE_URL/topmovies";
    echo
done

# get movies by year
echo "> get movies by year"
for i in $(seq 2001 2005); do
    curl "$INVOKE_URL/topmovies/$i"
    echo
done

# delete movie
echo "> delete movie from 2002"
curl -X DELETE "$INVOKE_URL/topmovies/2002"
echo

# get movies
echo "> get movies"
curl "$INVOKE_URL/topmovies"
