-- منتجات تجريبية (اختياري). آمن لإعادة التشغيل: لا يكرر المنتج إن وُجد بنفس الاسم.
insert into public."Product"(category_id,name,description,price,size,color,stock_qty,min_stock,image_path)
select c.category_id, v.name, v.descr, v.price, v.size, v.color, v.stock, v.min_stock, v.img
from (values
 ('ملابس رياضية','قميص الأداء — Pro Elite','قماش تقني خفيف بتهوية عالية وقصة رياضية مريحة.',28500,'M / L / XL','أسود',18,5,'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=900'),
 ('ملابس رياضية','طقم تدريب أساسي','طقم متكامل للتدريب اليومي بحرية حركة.',42000,'S / M / L / XL','أبيض',12,5,'https://images.unsplash.com/photo-1506629905607-d9c297d3d7c7?w=900'),
 ('أحذية','Velocity Runner 02','حذاء جري بتوسيد مرن وثبات ممتاز.',68500,'40–45','أحمر / أسود',9,4,'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900'),
 ('أحذية','Court Pro Sneaker','مصمم للحركة السريعة داخل الملعب.',73500,'40–45','أبيض',3,5,'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=900'),
 ('كرات','كرة قدم Match X','كرة متوازنة للمباريات والتدريبات.',35000,'مقاس 5','أبيض / أسود',24,6,'https://images.unsplash.com/photo-1614632537423-1e6c2e7e0e5d?w=900'),
 ('كرات','كرة سلة Control','قبضة محسنة وتحكم ثابت في الملعب.',39500,'مقاس 7','برتقالي',7,4,'https://images.unsplash.com/photo-1519861531473-9200262188bf?w=900'),
 ('جوائز','كأس البطولة الذهبي','كأس أنيق مناسب لتكريم الأبطال والفرق.',56000,'32 سم','ذهبي',5,2,'https://images.unsplash.com/photo-1567427017947-545c5f8d16ad?w=900'),
 ('جوائز','ميدالية التميز','ميدالية معدنية بتشطيب فاخر وشريط قابل للتخصيص.',9500,'قياسي','ذهبي',42,10,'https://images.unsplash.com/photo-1517466787929-bc90951d0974?w=900')
) as v(cat,name,descr,price,size,color,stock,min_stock,img)
join public."Category" c on c.name = v.cat
where not exists (select 1 from public."Product" p where p.name = v.name);
