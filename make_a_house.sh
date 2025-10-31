mkdir house
cd house
mkdir 1_floor 2_floor 3_floor 4_floor podval cherdak
cd 1_floor
mkdir 1_bedroom 2_bedroom 3_bedroom toilet kitchen stairs_to_2_floor
cd kitchen
echo 'доска доска доска доска большая доска и гвозди' > table.txt
cd ../1_bedroom
mkdir bed wardrobe window
echo 'мягкий матрас и подушки' > bed/mattress
echo 'одежда: рубашки, брюки, платья' > wardrobe/clothes
echo 'вид на сад' > window/view
cd ../2_bedroom
mkdir bed desk window
echo 'ортопедический матрас' > bed/mattress
echo 'компьютер и книги' > desk/contents
echo 'вид на улицу' > window/view
cd ../3_bedroom
mkdir bed bookshelf window
echo 'детский матрас' > bed/mattress
echo 'сказки и учебники' > bookshelf/books
echo 'вид на детскую площадку' > window/view
cd ../toilet
mkdir sink toilet_bowl shower
echo 'зеркало и мыло' > sink/contents
echo 'чистый' > toilet_bowl/status
echo 'теплая вода' > shower/water_temperature
chmod 600 toilet/toilet_bowl/status
chmod 644 kitchen/table
cd ../../2_floor
mkdir living_room study_room bathroom balcony stairs_to_1_floor stairs_to_3_floor
cd living_room
mkdir sofa tv_table fireplace
echo 'кожаный диван на 3 места' > sofa/description
echo 'телевизор 55 дюймов' > tv_table/tv
echo 'декоративный камин' > fireplace/type
cd ../study_room
mkdir desk bookshelf computer
echo 'дубовый письменный стол' > desk/material
echo 'энциклопедии и художественная литература' > bookshelf/books
echo 'мощный ПК для работы' > computer/specs
cd ../bathroom
mkdir bathtub sink mirror
echo 'чугунная ванна' > bathtub/material
echo 'двойная раковина' > sink/type
echo 'большое зеркало' > mirror/size
chmod 755 ../bathroom/
cd ../../3_floor
mkdir nothing nothing nothing