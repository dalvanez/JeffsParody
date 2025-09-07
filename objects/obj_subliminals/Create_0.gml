text = atrophy_random_text();
intensity = global.atrophy/(atrophy_threshold*3.25);
size = clamp(sqr((global.atrophy*.4))/40,.1,2.5)+1;

var _showlen = clamp(string_length(string(text))+20,20,200);
alarm[0] = random_range(_showlen-15,_showlen);