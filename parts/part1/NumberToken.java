public class NumberToken extends Token
{
    public NumberToken(int kind, String image)
    {
        super(kind, image);
    }

    @Override
    public Object getValue()
    {
        return Integer.valueOf(image);
    }
}


