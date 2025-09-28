function rpi = two_d_rpi(t,gen_curve, fig)
% The function defines radius at pi for each tube.
tlen = length(t);
rpi = zeros(1,tlen);

% Tubes in fig.9 without buffering tube
if ismember(fig, ["fig9a", "fig9b", "fig9bm", "fig9c", "fig9d","fig9e"])
    for i = 1:tlen-1
        switch fig
            case "fig9a"
                rpi(i) = 2;
            case "fig9c"
                rpi(i) = -0.5*cos(2*pi/40*(t(i)-20))+1.5;
            case "fig9b"
                rpi(i) = 1*cos(2*pi/40*(t(i)-20))+3;
            case "fig9bm"
                if t(i)<=2.0623
                    rpi(i) = 1*cos(2*pi/40*(t(i)-20))+3;
                elseif t(i)<=40
                    rpi(i) = min([2.052 + 0.05*(t(i)-2.0623),...
                        1.3*2,1*cos(2*pi/40*(t(i)-20))+3]);
                else
                    rpi(i) = 2;
                end
            case "fig9d"
                rpi(i) = 2;
            case "fig9e"
                dy = 0*t+2+gen_curve(2,:);
                tan_vector = zeros(2,tlen);
                tan_vector(:,i) = gen_curve(:,i+1) - gen_curve(:,i);
                cos_tan_vector = tan_vector(1,i)/norm(tan_vector(:,i));
                rpi(i) = dy(i)./cos_tan_vector;
        end
    end
% Tubes in fig.9 with a funnel (new version after the major revision)
elseif ismember(fig, ["fig9af", "fig9bf", "fig9bmf", "fig9cf", "fig9df",...
        "fig9ef"])
    for i = 1:tlen-1
        if t(i) < 10
            rpi(i) = 8;
        elseif t(i) < 15
            rpi(i) = -2/25*(t(i)-10)^2+8;
        elseif t(i) < 25
            rpi(i) = 1/25*(t(i)-25)^2+2;
        else
            switch fig
                case "fig9af"
                    rpi(i) = 2;
                case "fig9cf"
                    rpi(i) = -0.5*cos(2*pi/40*(t(i)-45))+1.5;
                case "fig9bf"
                    rpi(i) = 1*cos(2*pi/40*(t(i)-45))+3;
                case "fig9bmf"
                    if t(i)<=27.0623
                        rpi(i) = 1*cos(2*pi/40*(t(i)-45))+3;
                    elseif t(i)<=65
                        rpi(i) = min([2.052 + 0.05*(t(i)-27.0623),...
                            1.3*2,1*cos(2*pi/40*(t(i)-45))+3]);
                    else
                        rpi(i) = 2;
                    end
                case "fig9df"
                    rpi(i) = 2;
                case "fig9ef"
                    dy = 0*t+2+gen_curve(2,:);
                    tan_vector = zeros(2,tlen);
                    tan_vector(:,i) = gen_curve(:,i+1) - gen_curve(:,i);
                    cos_tan_vector = tan_vector(1,i)/norm(tan_vector(:,i));
                    rpi(i) = dy(i)./cos_tan_vector;
            end
        end
    end
% Tubes in other figures
else
    switch fig
        case "fig2a" % straight tube with straight generating curve
            rpi = 0.5*ones(1,tlen);
        case "fig2b" % curve tube with curved generating curve
            rpi = 0.5*ones(1,tlen);
        case "fig2c" % straight tube with curved generating curve
            dy = 0*t+ 0.2 +gen_curve(2,:);
            tan_vector = zeros(2,tlen);
            for i = 1:tlen-1
                tan_vector(:,i) = gen_curve(:,i+1) - gen_curve(:,i);
                cos_tan_vector = tan_vector(1,i)/norm(tan_vector(:,i));
                rpi(i) = dy(i)./cos_tan_vector;
            end
        case "fig8a" % shrinking tube
            rpi = 0.1*(t-2).^2+0.1;
        case "fig8b" % expanding tube
            rpi = -0.1*(t-2).^2+0.9;
        case "fig8bm" % modified expanding tube
            for i = 1:tlen
                % rpi(i) = min([-0.1*(t(i)-2)^2+0.9, ...
                %     0.5 * exp(0.1*t(i)), 1.2 * 0.5]);
                rpi(i) = min([-0.1*(t(i)-2)^2+0.9, ...
                    0.5 + (0.1*(t(i))), 1.4 * 0.5]);
            end
    end
end
