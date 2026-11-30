public class IdBoolToken extends Token
{
    public IdBoolToken(int kind, String image)
    {
        super(kind, image);
    }

    @Override
    public Object getValue()
    {
        return image;
    }
}
