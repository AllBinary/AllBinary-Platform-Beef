// Generated Code Do Not Modify
namespace AllBinary
{

    public class PathParser
    {

        public this()
        {
        }
    

        public static String[] tokenize(String d)
        {
        BasicArrayList tokens = new BasicArrayListD();
        StringBuffer sb = new StringBuffer();
        for (int32 i = 0; i < JString.length(d); i++)
        {
            char16 c = JString.charAt(d, i);
            if (((((c == ((char16)' ')) || (c == ((char16)','))) || (c == ((char16)'\t'))) || (c == ((char16)'\n'))) || (c == ((char16)'\r')))
            {
                if (sb.length() > 0)
                {
                    tokens.add(JR.toString(sb));
                    sb.setLength(0);
                }
            }
            else if ((((((((((c == ((char16)'M')) || (c == ((char16)'m'))) || (c == ((char16)'L'))) || (c == ((char16)'l'))) || (c == ((char16)'V'))) || (c == ((char16)'v'))) || (c == ((char16)'C'))) || (c == ((char16)'c'))) || (c == ((char16)'Z'))) || (c == ((char16)'z')))
            {
                if (sb.length() > 0)
                {
                    tokens.add(JR.toString(sb));
                    sb.setLength(0);
                }
                tokens.add(JString.valueOf(c));
            }
            else
            {
                sb.append_(c);
            }
        }
        if (sb.length() > 0)
        {
            tokens.add(JR.toString(sb));
        }
        String[] res = new String[tokens.size()];
        tokens.toArrayType(res);
        return res;
        }
    

        public static int32 parsePath(String d, int32[] outX, int32[] outY, int32 maxPoints)
        {
        String[] tokens = PathParser.tokenize(d);
        int32[] count = new int32[] (0);
        FixedPoint fixedPoint = FixedPoint.getInstance();
        int32 curX = 0;
        int32 curY = 0;
        int32 startX = 0;
        int32 startY = 0;
        int32 idx = 0;
        while (idx < ((int32)tokens.Count))
        {
            String tok = tokens[idx++];
            char16 cmd = JString.charAt(tok, 0);
            if ((cmd == ((char16)'M')) || (cmd == ((char16)'m')))
            {
                int32 x = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 y = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                if (cmd == ((char16)'m'))
                {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                startX = x;
                startY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            else if ((cmd == ((char16)'L')) || (cmd == ((char16)'l')))
            {
                int32 x = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 y = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                if (cmd == ((char16)'l'))
                {
                    x += curX;
                    y += curY;
                }
                curX = x;
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            else if ((cmd == ((char16)'V')) || (cmd == ((char16)'v')))
            {
                int32 y = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                if (cmd == ((char16)'v'))
                {
                    y += curY;
                }
                curY = y;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            else if ((cmd == ((char16)'C')) || (cmd == ((char16)'c')))
            {
                int32 x1 = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 y1 = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 x2 = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 y2 = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 x3 = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                int32 y3 = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                if (cmd == ((char16)'c'))
                {
                    x1 += curX;
                    y1 += curY;
                    x2 += curX;
                    y2 += curY;
                    x3 += curX;
                    y3 += curY;
                }
                PGUtil.getInstance().flattenCubicBezier(curX, curY, x1, y1, x2, y2, x3, y3, outX, outY, count, maxPoints);
                curX = x3;
                curY = y3;
            }
            else if ((cmd == ((char16)'Z')) || (cmd == ((char16)'z')))
            {
                curX = startX;
                curY = startY;
                outX[count[0]] = curX;
                outY[count[0]] = curY;
                count[0]++;
            }
            while ((idx < ((int32)tokens.Count)) && (!(PathParser.isCommand(tokens[idx]))))
            {
                if ((((cmd == ((char16)'M')) || (cmd == ((char16)'m'))) || (cmd == ((char16)'L'))) || (cmd == ((char16)'l')))
                {
                    int32 x = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                    int32 y = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                    if ((cmd == ((char16)'m')) || (cmd == ((char16)'l')))
                    {
                        x += curX;
                        y += curY;
                    }
                    curX = x;
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                }
                else if ((cmd == ((char16)'V')) || (cmd == ((char16)'v')))
                {
                    int32 y = fixedPoint.toFixed(JDouble.parseDouble(tokens[idx++]));
                    if (cmd == ((char16)'v'))
                    {
                        y += curY;
                    }
                    curY = y;
                    outX[count[0]] = curX;
                    outY[count[0]] = curY;
                    count[0]++;
                }
            }
        }
        return count[0];
        }
    

        public static bool isCommand(String tok)
        {
        char16 c = JString.charAt(tok, 0);
        return JString.indexOf("MmLlVvCcZz", c) >= 0;
        }
    }
}

