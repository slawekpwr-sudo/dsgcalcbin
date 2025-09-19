.class Lcom/mob/tools/network/NetCommunicator$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/network/HttpResponseCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/tools/network/NetCommunicator;->a([B[Ljava/lang/String;)Lcom/mob/tools/network/HttpResponseCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:[Ljava/lang/String;

.field final synthetic b:[B

.field final synthetic c:Lcom/mob/tools/network/NetCommunicator;


# direct methods
.method constructor <init>(Lcom/mob/tools/network/NetCommunicator;[Ljava/lang/String;[B)V
    .locals 0

    .line 278
    iput-object p1, p0, Lcom/mob/tools/network/NetCommunicator$2;->c:Lcom/mob/tools/network/NetCommunicator;

    iput-object p2, p0, Lcom/mob/tools/network/NetCommunicator$2;->a:[Ljava/lang/String;

    iput-object p3, p0, Lcom/mob/tools/network/NetCommunicator$2;->b:[B

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/network/HttpConnection;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 280
    invoke-interface {p1}, Lcom/mob/tools/network/HttpConnection;->getResponseCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/16 v3, 0xc8

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-ne v0, v3, :cond_0

    .line 284
    :try_start_0
    invoke-interface {p1}, Lcom/mob/tools/network/HttpConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Lcom/mob/tools/network/HttpConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 285
    :goto_0
    :try_start_1
    new-instance v7, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v7}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v4, 0x400

    :try_start_2
    new-array v4, v4, [B

    .line 287
    invoke-virtual {v6, v4}, Ljava/io/InputStream;->read([B)I

    move-result v8

    :goto_1
    const/4 v9, -0x1

    if-eq v8, v9, :cond_1

    .line 289
    invoke-virtual {v7, v4, v5, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 290
    invoke-virtual {v6, v4}, Ljava/io/InputStream;->read([B)I

    move-result v8

    goto :goto_1

    .line 292
    :cond_1
    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v4

    if-ne v0, v3, :cond_3

    .line 300
    iget-object v3, p0, Lcom/mob/tools/network/NetCommunicator$2;->c:Lcom/mob/tools/network/NetCommunicator;

    invoke-static {v3, p1}, Lcom/mob/tools/network/NetCommunicator;->a(Lcom/mob/tools/network/NetCommunicator;Lcom/mob/tools/network/HttpConnection;)J

    move-result-wide v8

    const-wide/16 v10, -0x1

    cmp-long p1, v8, v10

    if-eqz p1, :cond_2

    .line 301
    array-length p1, v4

    int-to-long v10, p1

    cmp-long p1, v8, v10

    if-nez p1, :cond_2

    .line 309
    iget-object p1, p0, Lcom/mob/tools/network/NetCommunicator$2;->a:[Ljava/lang/String;

    iget-object v0, p0, Lcom/mob/tools/network/NetCommunicator$2;->c:Lcom/mob/tools/network/NetCommunicator;

    iget-object v3, p0, Lcom/mob/tools/network/NetCommunicator$2;->b:[B

    invoke-static {v0, v3, v4}, Lcom/mob/tools/network/NetCommunicator;->a(Lcom/mob/tools/network/NetCommunicator;[B[B)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    new-array p1, v2, [Ljava/io/Closeable;

    aput-object v7, p1, v5

    aput-object v6, p1, v1

    .line 311
    invoke-static {p1}, Lcom/mob/commons/s;->a([Ljava/io/Closeable;)V

    return-void

    .line 302
    :cond_2
    :try_start_3
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    const-string v3, "010ghhi,diShch3cfeg"

    .line 303
    invoke-static {v3}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "0067egVhchWcfeg"

    .line 304
    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, -0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "005eXcicidcci"

    .line 305
    invoke-static {v0}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "Illegal content length"

    invoke-virtual {p1, v0, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    new-instance v0, Lcom/mob/tools/network/NetCommunicator$NetworkError;

    invoke-static {p1}, Lcom/mob/tools/utils/HashonHelper;->fromHashMap(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/mob/tools/network/NetCommunicator$NetworkError;-><init>(Ljava/lang/String;)V

    throw v0

    .line 295
    :cond_3
    new-instance p1, Ljava/lang/String;

    const-string/jumbo v3, "utf-8"

    invoke-direct {p1, v4, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {p1}, Lcom/mob/tools/utils/HashonHelper;->fromJson(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p1

    const-string v3, "010ghhiNdi4hch$cfeg"

    .line 296
    invoke-static {v3}, Lcom/mob/commons/o;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    new-instance v0, Lcom/mob/tools/network/NetCommunicator$NetworkError;

    invoke-static {p1}, Lcom/mob/tools/utils/HashonHelper;->fromHashMap(Ljava/util/HashMap;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/mob/tools/network/NetCommunicator$NetworkError;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v7, v4

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object v6, v4

    move-object v7, v6

    :goto_2
    new-array v0, v2, [Ljava/io/Closeable;

    aput-object v7, v0, v5

    aput-object v6, v0, v1

    .line 311
    invoke-static {v0}, Lcom/mob/commons/s;->a([Ljava/io/Closeable;)V

    .line 312
    throw p1
.end method
