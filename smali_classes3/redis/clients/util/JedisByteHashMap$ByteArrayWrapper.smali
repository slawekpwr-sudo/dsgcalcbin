.class final Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;
.super Ljava/lang/Object;
.source "JedisByteHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lredis/clients/util/JedisByteHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ByteArrayWrapper"
.end annotation


# instance fields
.field private final data:[B


# direct methods
.method public constructor <init>([B)V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_0

    .line 92
    iput-object p1, p0, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->data:[B

    return-void

    .line 90
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
.end method

.method static synthetic access$000(Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;)[B
    .locals 0

    .line 85
    iget-object p0, p0, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->data:[B

    return-object p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 97
    instance-of v0, p1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 100
    :cond_0
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->data:[B

    check-cast p1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;

    iget-object p1, p1, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->data:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public hashCode()I
    .locals 1

    .line 105
    iget-object v0, p0, Lredis/clients/util/JedisByteHashMap$ByteArrayWrapper;->data:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method
