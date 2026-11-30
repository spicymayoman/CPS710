public class IdMatToken extends Token
{
    public IdMatToken(int kind, String image)
    {
        super(kind, image);
    }

    @Override
    public Object getValue()
    {
        return image;
    }
}
