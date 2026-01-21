function fish_greeting
	greeting_ladybug
end

function greeting_ladybug
    set_color brgreen
	echo -n Добро пожаловать, мой господин!
	set_color normal
	print-myimg ladybug
	echo (set_color brred; echo -n Баба жук; set_color normal) в (set_color bryellow; echo -n 24 км; set_color normal) от вас
end

function greeting_hutao
    set_color brgreen
	echo Добро пожаловать, мой господин!
	set_color normal
	print-myimg hutao
	echo (set_color brred; echo -n Ху Тао; set_color normal) недалеко от (set_color bryellow; echo -n Leniv4ik; set_color normal)
end

function greeting_heavens
	set_color normal
	print-myimg heaven_blessing1
	echo (set_color brred; echo -n Хуа Чэн; set_color normal) и (set_color white; echo -n Се Лянь; set_color normal) приветствуют вас, госпожа
end
