String[] fechasFull = {"11-Feb","12-Feb","13-Feb","14-Feb","15-Feb","16-Feb","17-Feb","18-Feb","19-Feb","20-Feb","21-Feb","22-Feb","23-Feb","24-Feb","25-Feb","26-Feb","27-Feb","28-Feb","01-Mar","02-Mar","03-Mar","04-Mar","05-Mar","06-Mar","07-Mar","08-Mar","09-Mar","10-Mar","11-Mar"};
String[] fechasConValor = {"11-Feb","12-Feb","13-Feb","15-Feb","17-Feb","24-Feb","25-Feb","26-Feb","27-Feb","02-Mar","03-Mar","04-Mar","06-Mar","08-Mar","09-Mar","10-Mar","11-Mar"};
float[] valoresConValor = {64.46,62.65,62.75,62.76,62.53,64.80,64.95,65.21,67.02,71.23,74.56,74.65,90.90,108.05,88.69,83.71,91.98};
float[] precios;
int margen = 60;
int radioPunto = 5;
void setup(){
  size(1100,520); textAlign(CENTER,CENTER); textSize(10);
  precios = new float[fechasFull.length];
  float ultimo = valoresConValor[0];
  for(int i=0;i<fechasFull.length;i++){
    String f = fechasFull[i];
    for(int j=0;j<fechasConValor.length;j++){
      if(fechasConValor[j].equals(f)){ ultimo = valoresConValor[j]; break; }
    }
    precios[i] = ultimo;
  }
  noLoop();
}
void draw(){
  background(255);
  stroke(0); line(margen,margen,margen,height-margen); line(margen,height-margen,width-margen,height-margen);
  if(precios==null||precios.length<2){ fill(0); text("No hay suficientes datos para graficar.", width/2, height/2); return; }
  float minP = min(precios); float maxP = max(precios);
  float padding = (maxP - minP) * 0.08; if(padding==0) padding = 1;
  minP -= padding; maxP += padding;
  int n = precios.length;
  float espacioX = (width - 2*margen) / float(max(1,n-1));
  stroke(30,120,200); strokeWeight(2); noFill(); beginShape();
  for(int i=0;i<n;i++){ float x = margen + i*espacioX; float y = map(precios[i],minP,maxP,height-margen,margen); vertex(x,y); }
  endShape();
  for(int i=0;i<n;i++){ float x = margen + i*espacioX; float y = map(precios[i],minP,maxP,height-margen,margen);
    fill(255); stroke(30,120,200); ellipse(x,y,radioPunto*2,radioPunto*2); noStroke(); fill(0); text(nf(precios[i],0,2), x, y - radioPunto - 10);
  }
  pushMatrix();
  translate(0, height - margen + 6);
  fill(0); textSize(9);
  for(int i=0;i<n;i++){ float x = margen + i*espacioX; pushMatrix(); translate(x,0); rotate(-PI/4); text(fechasFull[i],0,0); popMatrix(); }
  popMatrix();
  fill(0); textSize(14); text("091-26-14450 ", width/2, 22);
  fill(80); textSize(11); text("Gabriel Rodriguez", width/2, height - 8);
}
