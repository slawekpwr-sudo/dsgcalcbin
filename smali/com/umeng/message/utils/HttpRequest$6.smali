.class Lcom/umeng/message/utils/HttpRequest$6;
.super Lcom/umeng/message/utils/HttpRequest$b;
.source "HttpRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/utils/HttpRequest;->receive(Ljava/io/Writer;)Lcom/umeng/message/utils/HttpRequest;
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

.field final synthetic b:Ljava/io/Writer;

.field final synthetic c:Lcom/umeng/message/utils/HttpRequest;


# direct methods
.method constructor <init>(Lcom/umeng/message/utils/HttpRequest;Ljava/io/Closeable;ZLjava/io/BufferedReader;Ljava/io/Writer;)V
    .locals 0

    .line 1894
    iput-object p1, p0, Lcom/umeng/message/utils/HttpRequest$6;->c:Lcom/umeng/message/utils/HttpRequest;

    iput-object p4, p0, Lcom/umeng/message/utils/HttpRequest$6;->a:Ljava/io/BufferedReader;

    iput-object p5, p0, Lcom/umeng/message/utils/HttpRequest$6;->b:Ljava/io/Writer;

    invoke-direct {p0, p2, p3}, Lcom/umeng/message/utils/HttpRequest$b;-><init>(Ljava/io/Closeable;Z)V

    return-void
.end method


# virtual methods
.method public a()Lcom/umeng/message/utils/HttpRequest;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1898
    iget-object v0, p0, Lcom/umeng/message/utils/HttpRequest$6;->c:Lcom/umeng/message/utils/HttpRequest;

    iget-object v1, p0, Lcom/umeng/message/utils/HttpRequest$6;->a:Ljava/io/BufferedReader;

    iget-object v2, p0, Lcom/umeng/message/utils/HttpRequest$6;->b:Ljava/io/Writer;

    invoke-virtual {v0, v1, v2}, Lcom/umeng/message/utils/HttpRequest;->copy(Ljava/io/Reader;Ljava/io/Writer;)Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0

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

    .line 1894
    invoke-virtual {p0}, Lcom/umeng/message/utils/HttpRequest$6;->a()Lcom/umeng/message/utils/HttpRequest;

    move-result-object v0

    return-object v0
.end method
