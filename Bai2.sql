USE RikkeiClinicDB;

delimiter //
create procedure AddInventory( in p_item_id int, in p_quantity int )
begin 
	update Inventory
    set stock_quantity = stock_quantity + p_quantity
    where item_id = p_item_id;
end//
delimiter ;

 -- gọi hàm 
call AddInventory(10, -500);

/* gaiir thích : lênh update là lệnh cộng dồn , mà hệ thống khong kiểm tra giá 
trị của p_quantity nên phép cộng với số âm sẽ trở thành phép trừ
*/

-- code lại
drop procedure if exists AddInventory;
delimiter //
create procedure AddInventory( in p_item_id int, in p_quantity int )
begin 
	if p_quantity > 0 then 
		update Inventory
		set stock_quantity = stock_quantity + p_quantity
		where item_id = p_item_id;
	else 
		signal sqlstate  '45000'
        set message_text = 'Lỗi';
	end if ;
end//
delimiter ;