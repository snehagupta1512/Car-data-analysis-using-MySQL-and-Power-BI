create database Car;
create table master_table as
select car_data.Car_ID, Brand, Model, Year, Fuel_Type, Transmission, Color, Owner_Type, Mileage_kmpl, Price_Lakh, 
Provider, Policy_Number, Expiry_Date, Status, Owner_Name, Contact, City, Purchase_Year, Sale_Price_Lakh,
Sale_Date, Buyer_Name, Service_Type, Service_Date, Service_Cost, Service_Center
from car_data
left join insurance
on car_data.Car_ID = insurance.Car_ID
left join owners
on owners.Car_ID = car_data.Car_ID
left join sales
on sales.Car_ID = car_data.Car_ID
left join service_history
on service_history.Car_ID = car_data.Car_ID;

Desc master_table;
select * from master_table;