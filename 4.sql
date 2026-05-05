create database pharmacy_demo;
use pharmacy_demo;

create table pharmacy_inventory (
    inventory_id int auto_increment primary key,
    drug_name varchar(255) not null,
    batch_number varchar(50),
    expiry_date date not null,
    quantity int not null
);

insert into pharmacy_inventory (drug_name, batch_number, expiry_date, quantity) values
('paracetamol','B001','2026-05-01',1000),
('amoxicillin','B002','2026-06-15',500),
('ibuprofen','B003','2026-05-20',800),
('paracetamol','B004','2026-05-10',600);

create index drug_idx on pharmacy_inventory(drug_name);
create index expiry_idx on pharmacy_inventory(expiry_date);

explain analyze
select * from pharmacy_inventory
where drug_name = 'paracetamol' and expiry_date = '2026-05-10';

drop index drug_idx on pharmacy_inventory;
drop index expiry_idx on pharmacy_inventory;

create index drug_expiry_idx on pharmacy_inventory(drug_name, expiry_date);

explain analyze
select * from pharmacy_inventory
where drug_name = 'paracetamol' and expiry_date = '2026-05-10';

select * from pharmacy_inventory
where drug_name like '%para%';

create fulltext index ft_drug on pharmacy_inventory(drug_name);

select * from pharmacy_inventory
where match(drug_name) against('para*' in boolean mode);


