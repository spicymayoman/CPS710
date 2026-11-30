public class StringToken extends Token
{
    public StringToken(int kind, String image)
    {
        super(kind, image);
    }

    @Override
    public Object getValue()
    {
        String s = image.substring(1, image.length() - 1);
        String result = "";

        for (int i = 0; i < s.length(); i++)
        {
            if (s.charAt(i) == '\\' && i + 1 < s.length())
            {
                i++;
                char next = s.charAt(i);

                if (next == 'n')
                    result += '\n';
                else if (next == 't')
                    result += '\t';
                else if (next == '\\')
                    result += '\\';
                else if (next == '"')
                    result += '"';
            }
            else
            {
                result += s.charAt(i);
            }
        }

        return result;
    }
}


