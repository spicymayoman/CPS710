public class IdNumToken extends Token
{
    public IdNumToken(int kind, String image)
    {
        super(kind, image);
    }

    @Override
    public Object getValue()
    {
        return image;
    }
}
