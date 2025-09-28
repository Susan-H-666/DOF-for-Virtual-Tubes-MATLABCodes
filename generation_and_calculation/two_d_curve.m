function gen_curve = two_d_curve(t,arg)
% The function defines generator curves for each tube.
%% Straight generator curve
if ismember(arg, ["fig2a","fig8a","fig8b","fig8bm",...
        "fig9a","fig9b","fig9bm","fig9c",...
        "fig9af","fig9bf","fig9bmf","fig9cf"])
    gen_curve = [t;0*t];
end

%% Long curving generator curve consists of several arcs, without a buffering tube
if ismember(arg, ["fig9d", "fig9e"])
    t0 = t;
    len = length(t0);
    gen_curve = zeros(2,len);
    for k = 1:len
        % The number of cycle of curve that t experience
            t0(k) = t0(k);
            i = floor(t0(k)/(8*pi/3));

            if t0(k) < i*8*pi/3+2*pi/3
                x = 4*cos(0.25*t0(k)-pi/2-2*pi/3*i)+8*i;
                y = 4*sin(0.25*t0(k)-pi/2-2*pi/3*i)+4;
            elseif t0(k) < i*8*pi/3+2*pi
                x = 4*cos(-0.25*t0(k)+5*pi/6+2*pi/3*i)+4+8*i;
                y = 4*sin(-0.25*t0(k)+5*pi/6+2*pi/3*i)-4*sqrt(3)+4;
            elseif t0(k) <= i*8*pi/3+8*pi/3
                x = 4*cos(0.25*t0(k)-7*pi/6-2*pi/3*i)+8+8*i;
                y = 4*sin(0.25*t0(k)-7*pi/6-2*pi/3*i)+4;
            end
        gen_curve(:,k) = [x;y];
    end
end

%% Long curving generator curve consists of several arcs, with a buffering funnel
if ismember(arg, ["fig9df", "fig9ef"])
    t0 = t;
    len = length(t0);
    gen_curve = zeros(2,len);
    for k = 1:len
        % The number of cycle of curve that t experience
        if t0(k) < 25
            x = t0(k);
            y = 0;
        else
            t0(k) = t0(k)-25;
            i = floor(t0(k)/(8*pi/3));

            if t0(k) < i*8*pi/3+2*pi/3
                x = 4*cos(0.25*t0(k)-pi/2-2*pi/3*i)+8*i+25;
                y = 4*sin(0.25*t0(k)-pi/2-2*pi/3*i)+4;
            elseif t0(k) < i*8*pi/3+2*pi
                x = 4*cos(-0.25*t0(k)+5*pi/6+2*pi/3*i)+4+8*i+25;
                y = 4*sin(-0.25*t0(k)+5*pi/6+2*pi/3*i)-4*sqrt(3)+4;
            elseif t0(k) <= i*8*pi/3+8*pi/3
                x = 4*cos(0.25*t0(k)-7*pi/6-2*pi/3*i)+8+8*i+25;
                y = 4*sin(0.25*t0(k)-7*pi/6-2*pi/3*i)+4;
            end
        end
        gen_curve(:,k) = [x;y];
    end
end

%% Short curving generator curve consists of several arcs
if ismember(arg, ["fig2b", "fig2c"])
    len = length(t);
    gen_curve = zeros(2,len);
    for k = 1:len
        if t(k)<pi/3
            x = 2*cos(0.5*t(k)-pi/2)-2;
            y = 2*sin(0.5*t(k)-pi/2)+2;
        elseif t(k)<pi
            x = 2*cos(-0.5*t(k)+5*pi/6);
            y = 2*sin(-0.5*t(k)+5*pi/6)-2*sqrt(3)+2;
        else
            x = 2*cos(0.5*t(k)-7*pi/6)+2;
            y = 2*sin(0.5*t(k)-7*pi/6)+2;
        end
        gen_curve(:,k) = [x;y];
    end
end
