m1 = 290;    
m2 = 59;    
k1 = 16182;  
k2 = 19000;  
b1 = 1000;   
f = 0;        

A = [0, 0, 1, 0;
     0, 0, 0, 1;
     -k1/m1, k1/m1, -b1/m1, b1/m1;
     k1/m2, -(k1+k2)/m2, b1/m2, -b1/m2];

B = [0, 0;
     0, 0;
     1/m1, 0;
     -1/m2, k2/m2];

x0 = [0; 0; 0; 0];
tspan = [0, 10];  

z1 = @(t) 0.05 * sin(0.5 * pi * t); 
z2 = @(t) 0.05 * sin(20 * pi * t);  

state_eq = @(t, x, z_func) A*x + B*[f; z_func(t)];

[t1, x_sol1] = ode45(@(t,x) state_eq(t, x, z1), tspan, x0);
[t2, x_sol2] = ode45(@(t,x) state_eq(t, x, z2), tspan, x0);

x1_z1 = x_sol1(:,1);
x2_z1 = x_sol1(:,2);
x1_z2 = x_sol2(:,1);
x2_z2 = x_sol2(:,2);

figure('Name', '(z1)');

subplot(2,1,1);
plot(t1, x1_z1, 'b-', 'LineWidth', 1.5');
hold on;
plot(t1, z1(t1), 'k:', 'LineWidth', 1);
title('Respuesta de x_1 a z_1');
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('x_1', 'z_1');
grid on;
hold off;

subplot(2,1,2);
plot(t1, x2_z1, 'r-', 'LineWidth', 1.5');
hold on;
plot(t1, z1(t1), 'k:', 'LineWidth', 1);
title('Respuesta de x_2 a z_1');
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('x_2', 'z_1');
grid on;
hold off;

figure('Name', '(z2)');

subplot(2,1,1);
plot(t2, x1_z2, 'b-', 'LineWidth', 1.5');
hold on;
title('Respuesta de x_1 a z_2');
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('x_1'); 
grid on;
hold off;

subplot(2,1,2);
plot(t2, x2_z2, 'r-', 'LineWidth', 1.5');
hold on;
title('Respuesta de x_2 a z_2');
xlabel('Tiempo (s)');
ylabel('Desplazamiento (m)');
legend('x_2'); 
grid on;
hold off;