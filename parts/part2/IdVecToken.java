public class IdVecToken extends Token
{
    public IdVecToken(int kind, String image)
    {
        super(kind, image);
    }

    @Override
    public Object getValue()
    {
        return image;
    }
}
