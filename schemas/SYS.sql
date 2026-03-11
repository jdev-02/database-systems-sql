select * from customer;
select customer_name, city from customer where city='Fullton'
union
select customer_name, city from customer where city='Grove';

CUSTOMER_NAME                       CITY          
----------------------------------- ---------------
All Season Gifts                    Fullton         
Brookings Direct                    Grove           
Cricket Gift Shop                   Grove           
Grove Historical Museum Store       Fullton         
Toys Galore                         Fullton  


Select customer_name, customer.city from customer, rep
where customer.rep_num=rep.rep_num and rep.FIRST_NAME='Hui';

CUSTOMER_NAME                       CITY          
----------------------------------- ---------------
The Everything Shop                 Congaree        
Grove Historical Museum Store       Fullton         
Almondton General Store             Almondton       
Unique Gifts                        Northfield   

select customer_name, customer.city from customer, orders
where customer.customer_num=orders.customer_num;

CUSTOMER_NAME                       CITY          
----------------------------------- ---------------
Toys Galore                         Fullton         
The Everything Shop                 Congaree        
Johnson's Department Store          Northfield      
Brookings Direct                    Grove           
Almondton General Store             Almondton       
Toys Galore                         Fullton         
Almondton General Store             Almondton       
Unique Gifts                        Northfield  

Select customer_name, customer.city from customer, rep
where customer.rep_num=rep.rep_num and rep.FIRST_NAME='Hui'
intersect
select customer_name, customer.city from customer, orders
where customer.customer_num=orders.customer_num;

CUSTOMER_NAME                       CITY          
----------------------------------- ---------------
Almondton General Store             Almondton       
The Everything Shop                 Congaree        
Unique Gifts                        Northfield  

Select customer_name, customer.city from customer, rep
where customer.rep_num=rep.rep_num and rep.FIRST_NAME='Hui'
minus
select customer_name, customer.city from customer, orders
where customer.customer_num=orders.customer_num;

CUSTOMER_NAME                       CITY          
----------------------------------- ---------------
Grove Historical Museum Store       Fullton   

select customer_name, customer.city from customer, orders
where customer.customer_num=orders.customer_num
minus
Select customer_name, customer.city from customer, rep
where customer.rep_num=rep.rep_num and rep.FIRST_NAME='Hui';

CUSTOMER_NAME                       CITY          
----------------------------------- ---------------
Brookings Direct                    Grove           
Johnson's Department Store          Northfield      
Toys Galore                         Fullton   

CREATE USER week4_assignment_user IDENTIFIED BY CS3060;
GRANT CONNECT, RESOURCE TO week4_assignment_user;
GRANT UNLIMITED TABLESPACE TO week4_assignment_user;