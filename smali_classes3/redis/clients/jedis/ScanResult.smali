.class public Lredis/clients/jedis/ScanResult;
.super Ljava/lang/Object;
.source "ScanResult.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private cursor:[B

.field private results:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 18
    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/ScanResult;-><init>([BLjava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 22
    invoke-static {p1}, Lredis/clients/util/SafeEncoder;->encode(Ljava/lang/String;)[B

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/ScanResult;-><init>([BLjava/util/List;)V

    return-void
.end method

.method public constructor <init>([BLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lredis/clients/jedis/ScanResult;->cursor:[B

    .line 27
    iput-object p2, p0, Lredis/clients/jedis/ScanResult;->results:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getCursor()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 38
    invoke-virtual {p0}, Lredis/clients/jedis/ScanResult;->getStringCursor()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public getCursorAsBytes()[B
    .locals 1

    .line 49
    iget-object v0, p0, Lredis/clients/jedis/ScanResult;->cursor:[B

    return-object v0
.end method

.method public getResult()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lredis/clients/jedis/ScanResult;->results:Ljava/util/List;

    return-object v0
.end method

.method public getStringCursor()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lredis/clients/jedis/ScanResult;->cursor:[B

    invoke-static {v0}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
