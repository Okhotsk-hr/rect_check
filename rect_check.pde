boolean ifon[] = {false, false, false, false}; //左,右,上,下
int rect_l;
int rect_r;
int rect_t;
int rect_b;
int rect_x;
int rect_y;
int rect_w = 100;
int rect_h = 100;
void setup() {
    size(600,600);
    rect_l = 0;
    rect_r = width;
    rect_t = 0;
    rect_b = height;
    rect_x = width / 2 - 50;
    rect_y = height / 2 - 50;
}

void draw() {
    background(200);
    rect_l = 0;
    rect_r = width;
    rect_t = 0;
    rect_b = height;
    
    if (ifon[0]) {
        rect_l = rect_x;
    }
    if (ifon[1]) {
        rect_r = (rect_x + rect_w) - rect_l;
    }
    if (ifon[2]) {
        rect_t = rect_y;
    }
    if (ifon[3]) {
        rect_b = (rect_y + rect_h) - rect_t;
    }
    rect(rect_l,rect_t,rect_r,rect_b);
    rect(rect_x,rect_y,rect_w,rect_h);
}

void keyPressed() {
    if (key == 'w' || key == 'W') {
        ifon[2] = !ifon[2];
    }
    if (key == 'a' || key == 'A') {
        ifon[0] = !ifon[0];
    }
    if (key == 's' || key == 'S') {
        ifon[3] = !ifon[3];
    }
    if (key == 'd' || key == 'D') {
        ifon[1] = !ifon[1];
    }
}