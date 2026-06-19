
import streamlit as st
import pandas as pd

st.set_page_config(page_title="Local Food Wastage Management System", layout="wide")

# Load Data

providers = pd.read_csv("../data/providers_data.csv")
receivers = pd.read_csv("../data/receivers_data.csv")
food = pd.read_csv("../data/food_listings_data.csv")
claims = pd.read_csv("../data/claims_data.csv")

st.title("🍽️ Local Food Wastage Management System")

# Sidebar Filters

st.sidebar.header("Filters")

selected_city = st.sidebar.selectbox(
"Select City",
["All"] + sorted(food["Location"].unique().tolist())
)

selected_provider = st.sidebar.selectbox(
"Select Provider Type",
["All"] + sorted(food["Provider_Type"].unique().tolist())
)

selected_food = st.sidebar.selectbox(
"Select Food Type",
["All"] + sorted(food["Food_Type"].unique().tolist())
)

# Apply Filters

filtered_food = food.copy()

if selected_city != "All":
 filtered_food = filtered_food[filtered_food["Location"] == selected_city]

if selected_provider != "All":
 filtered_food = filtered_food[filtered_food["Provider_Type"] == selected_provider]

if selected_food != "All":
 filtered_food = filtered_food[filtered_food["Food_Type"] == selected_food]

# Metrics

st.header("Dashboard Overview")

col1, col2, col3, col4 = st.columns(4)

col1.metric("Providers", len(providers))
col2.metric("Receivers", len(receivers))
col3.metric("Food Listings", len(food))
col4.metric("Claims", len(claims))

# Charts

st.header("Food Type Distribution")
st.bar_chart(filtered_food["Food_Type"].value_counts())

st.header("Meal Type Distribution")
st.bar_chart(filtered_food["Meal_Type"].value_counts())

st.header("Claim Status Distribution")
st.bar_chart(claims["Status"].value_counts())

# Food Listings

st.header("Filtered Food Listings")
st.dataframe(filtered_food)

# Provider Contacts

st.header("Provider Contact Information")
st.dataframe(
providers[["Provider_ID", "Name", "Type", "City", "Contact"]]
)

# Receiver Contacts

st.header("Receiver Contact Information")
st.dataframe(
receivers[["Receiver_ID", "Name", "Type", "City", "Contact"]]
)
