void setup() {
  size(800, 800);
  background(0);
  pixelDensity(2);
  colorMode(RGB, 255);
}


int MAX_ITS = 50;
int it;


void draw() {
  for (int x = 0; x < width; ++x) {
    for (int y = 0; y < height; ++y) {
      double c_r = map(x, 0, width, -2.0, 1.0);
      double c_i = map(y, 0, height, -1.5, 1.5);
      
      double z_r = 0.0;
      double z_i = 0.0;
      
      for (it = 0; it < MAX_ITS; ++it) {
        // z^2 = (z_r + z_i * i)^2
        // => z_r^2 - z_i^2 + (2z_r * z_i)i 
        //         real         imaginary
        
        double Pz_r = z_r * z_r - z_i * z_i + c_r;
        double Pz_i = 2 * z_r * z_i + c_i;
        
        z_r = Pz_r;
        z_i = Pz_i;
        
        // if x^2 + y^2 > d^2 -> break
        int d = 2;
        if (z_r * z_r + z_i * z_i > d * d) {
          break;
        }
      }
      if (it == MAX_ITS) {
        stroke(0, 0, 0);
      } else{
        //float t = map(it, 0, MAX_ITS, 255, 0);
        //stroke(color(190, t, 85));
        float t = map(it, 0, MAX_ITS, 0, 8) / 8;
        t = sqrt(t) * 5 / 3;
      
        stroke(
          255 * t,
          60 + 130 * t,
          255 * (1 - t)
        );
      }
      
      point(x, y);
    }
  }
}
