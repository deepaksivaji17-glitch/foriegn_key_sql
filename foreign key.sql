use deepak_store;

create table customer(
   c_id int primary key auto_increment,
   c_name varchar(40),
   age int
   );
   select*from customer;
   
   insert into customer(c_name,age)
   values ("deepak" , 20),
    ("sruthi" , 18);
   
   select*from transactions;
   
   drop table transactions;
   
   create table transactions(
   t_id int primary key auto_increment,
   amount decimal(6,2),
   customer_id int,
   foreign key(customer_id) references customer(c_id)
   );
   
   select*from transactions;
     
   insert into transactions(amount,customer_id)
   values(45.30,1);

   insert into transactions(amount,customer_id)
   values(57.30,1);
   insert into transactions(amount,customer_id)
   values(80.30,null);
   
   alter table transactions
   drop foreign key transactions_ibfk_1;
   
   alter table transactions
   add constraint fk_c_id
   foreign key(customer_id)references customer(c_id);  
   
   delete from customer
   where c_id =1;
   
   
   
   
   
   
   
   
   
