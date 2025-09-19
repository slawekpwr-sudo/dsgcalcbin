.class Lcom/umeng/message/utils/HttpRequest$5;
.super Lcom/umeng/message/utils/HttpRequest$b;
.source "HttpRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/utils/HttpRequest;->receive(Ljava/lang/Appendable;)Lcom/umeng/message/utils/HttpRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/umeng/message/utils/HttpRequest$b<",
        "Lcom/umeng/message/utils/HttpRequest;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Ljava/io/BufferedReader;

.field final synthetic b:Ljava/lang/Appendable;

.field final synthetic c:Lcom/umeng/message/utils/HttpRequest;


# direct methods
.method constructor <init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/BufferedReader;Ljava/lang/Appendable;)V
    .locals 0

    .line 1869
    iput-object p1, p0, Lcom/umeng/message/utils/HttpRequest$5;->c:Lcom/umeng/message/utils/HttpRequest;

    iput-object p4, p0, Lcom/umeng/message/utils/HttpRequest$5;->a:Ljava/io/BufferedReader;

    iput-object p5, p0, Lcom/umeng/message/utils/HttpRequest$5;->b:Ljava/lang/Appendable;

    invoke-direct {p0, p2, p3}, Lcom/umeng/message/utils/HttpRequest$b;-><init>(Ljava/io/Closeable;Z)V

    return-void
.end method


# virtual methods
.method public a()Lcom/umeng/message/utils/HttpRequest;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1873
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest$5;->c:Lcom/umeng/message/utils/HttpRequest;

    invoke-static {v0}, Lcom/umeng/message/utils/HttpRequest;->access$100(Lcom/umeng/message/utils/HttpRequest;)I

    move-result v0

    invoke-static {v0}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object v0

    .line 1875
    :goto_0
    iget-object v1, p0, Lcom/umeng/message/utils/HttpRequest$5;->a:Ljava/io/BufferedReader;

    invoke-virtual {v1, v0}, Ljava/io/BufferedReader;->read(Ljava/nio/CharBuffer;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 1876
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->rewind()Ljava/nio/Buffer;

    .line 1877
    iget-object v2, p0, Lcom/umeng/message/utils/HttpRequest$5;->b:Ljava/lang/Appendable;

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3, v1}, Ljava/lang/Appendable;->append(Ljava/lang/CharSequence;II)Ljava/lang/Appendable;

    .line 1878
    invoke-virtual {v0}, Ljava/nio/CharBuffer;->rewind()Ljava/nio/Buffer;

    goto :goto_0

    .line 1880
    :cond_0
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest$5;->c:Lcom/umeng/message/utils/HttpRequest;

    return-object v0
.end method

.method public synthetic b()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/umeng/message/utils/HttpRequest$HttpRequestException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 1869
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest$5;->a()Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0

    return-object v0
.end method
