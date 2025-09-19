.class public Lorg/zbus/net/http/Message;
.super Ljava/lang/Object;
.source "Message.java"

# interfaces
.implements Lorg/zbus/net/Sync$Id;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zbus/net/http/Message$MessageProcessor;,
        Lorg/zbus/net/http/Message$MessageInvoker;,
        Lorg/zbus/net/http/Message$MessageHandler;,
        Lorg/zbus/net/http/Message$Meta;
    }
.end annotation


# static fields
.field public static final ACK:Ljava/lang/String; = "ack"

.field static final CLCR:[B

.field public static final CMD:Ljava/lang/String; = "cmd"

.field public static final CONTENT_LENGTH:Ljava/lang/String; = "content-length"

.field public static final CONTENT_TYPE:Ljava/lang/String; = "content-type"

.field private static final DEFAULT_ENCODING:Ljava/lang/String; = "UTF-8"

.field public static final DELAY:Ljava/lang/String; = "delay"

.field public static final ENCODING:Ljava/lang/String; = "encoding"

.field public static final HEARTBEAT:Ljava/lang/String; = "heartbeat"

.field public static final ID:Ljava/lang/String; = "id"

.field public static final KEY:Ljava/lang/String; = "key"

.field public static final KEY_GROUP:Ljava/lang/String; = "key_group"

.field static final KV_SPLIT:[B

.field public static final MASTER_MQ:Ljava/lang/String; = "master_mq"

.field public static final MASTER_TOKEN:Ljava/lang/String; = "master_token"

.field public static final MQ:Ljava/lang/String; = "mq"

.field public static final ORIGIN_ID:Ljava/lang/String; = "rawid"

.field public static final ORIGIN_STATUS:Ljava/lang/String; = "reply_code"

.field public static final ORIGIN_URL:Ljava/lang/String; = "origin_url"

.field public static final RECVER:Ljava/lang/String; = "recver"

.field public static final REMOTE_ADDR:Ljava/lang/String; = "remote-addr"

.field public static final SENDER:Ljava/lang/String; = "sender"

.field public static final SERVER:Ljava/lang/String; = "server"

.field public static final TOPIC:Ljava/lang/String; = "topic"

.field public static final TTL:Ljava/lang/String; = "ttl"

.field private static final log:Lorg/zbus/kit/log/Logger;


# instance fields
.field private body:[B

.field private head:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private meta:Lorg/zbus/net/http/Message$Meta;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 69
    const-class v0, Lorg/zbus/net/http/Message;

    invoke-static {v0}, Lorg/zbus/kit/log/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/zbus/kit/log/Logger;

    move-result-object v0

    sput-object v0, Lorg/zbus/net/http/Message;->log:Lorg/zbus/kit/log/Logger;

    const-string v0, "\r\n"

    .line 585
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lorg/zbus/net/http/Message;->CLCR:[B

    const-string v0, ": "

    .line 586
    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lorg/zbus/net/http/Message;->KV_SPLIT:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    new-instance v0, Lorg/zbus/net/http/Message$Meta;

    invoke-direct {v0}, Lorg/zbus/net/http/Message$Meta;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    .line 107
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    const/4 v0, 0x0

    .line 112
    check-cast v0, [B

    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    const-string v0, "connection"

    const-string v1, "Keep-Alive"

    .line 113
    invoke-virtual {p0, v0, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    new-instance v0, Lorg/zbus/net/http/Message$Meta;

    invoke-direct {v0}, Lorg/zbus/net/http/Message$Meta;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    .line 107
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    .line 117
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    const-string p1, "connection"

    const-string v0, "Keep-Alive"

    .line 118
    invoke-virtual {p0, p1, v0}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 121
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    new-instance v0, Lorg/zbus/net/http/Message$Meta;

    invoke-direct {v0}, Lorg/zbus/net/http/Message$Meta;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    .line 107
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    .line 122
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    const-string p1, "connection"

    const-string v0, "Keep-Alive"

    .line 123
    invoke-virtual {p0, p1, v0}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 68
    invoke-static {p0}, Lorg/zbus/net/http/Message;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static copyWithoutBody(Lorg/zbus/net/http/Message;)Lorg/zbus/net/http/Message;
    .locals 3

    .line 127
    new-instance v0, Lorg/zbus/net/http/Message;

    invoke-direct {v0}, Lorg/zbus/net/http/Message;-><init>()V

    .line 128
    new-instance v1, Lorg/zbus/net/http/Message$Meta;

    iget-object v2, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-direct {v1, v2}, Lorg/zbus/net/http/Message$Meta;-><init>(Lorg/zbus/net/http/Message$Meta;)V

    iput-object v1, v0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    .line 129
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v2, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(Ljava/util/Map;)V

    iput-object v1, v0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    .line 130
    iget-object p0, p0, Lorg/zbus/net/http/Message;->body:[B

    iput-object p0, v0, Lorg/zbus/net/http/Message;->body:[B

    return-object v0
.end method

.method private static findHeaderEnd([B)I
    .locals 7

    .line 620
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    add-int/lit8 v2, v1, 0x3

    if-ge v2, v0, :cond_4

    .line 622
    aget-byte v3, p0, v1

    const/16 v4, 0xd

    if-eq v3, v4, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v3, v1, 0x1

    .line 626
    aget-byte v5, p0, v3

    const/16 v6, 0xa

    if-eq v5, v6, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    add-int/lit8 v1, v1, 0x2

    .line 631
    aget-byte v1, p0, v1

    if-eq v1, v4, :cond_2

    :goto_1
    move v1, v2

    goto :goto_0

    .line 636
    :cond_2
    aget-byte v1, p0, v2

    if-eq v1, v6, :cond_3

    goto :goto_1

    :cond_3
    return v2

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method public static parse([B)Lorg/zbus/net/http/Message;
    .locals 7

    .line 647
    invoke-static {p0}, Lorg/zbus/net/http/Message;->findHeaderEnd([B)I

    move-result v0

    const-string v1, "Invalid input byte array"

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    add-int/lit8 v0, v0, 0x1

    .line 652
    new-instance v2, Lorg/zbus/net/http/Message;

    invoke-direct {v2}, Lorg/zbus/net/http/Message;-><init>()V

    const/4 v3, 0x0

    .line 653
    invoke-virtual {v2, p0, v3, v0}, Lorg/zbus/net/http/Message;->decodeHeaders([BII)V

    const-string v4, "content-length"

    .line 654
    invoke-virtual {v2, v4}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    return-object v2

    .line 659
    :cond_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 660
    array-length v5, p0

    add-int v6, v0, v4

    if-ne v5, v6, :cond_1

    .line 663
    new-array v1, v4, [B

    .line 664
    invoke-static {p0, v0, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 665
    invoke-virtual {v2, v1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    return-object v2

    .line 661
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 649
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static urlDecode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    const-string v0, "UTF8"

    .line 690
    invoke-static {p0, v0}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private static urlEncode(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    const-string v0, "UTF8"

    .line 699
    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private writeTo(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 671
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message$Meta;->writeTo(Ljava/io/OutputStream;)V

    .line 672
    sget-object v0, Lorg/zbus/net/http/Message;->CLCR:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 673
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 674
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 675
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 676
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 677
    sget-object v2, Lorg/zbus/net/http/Message;->KV_SPLIT:[B

    invoke-virtual {p1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 678
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    .line 679
    sget-object v1, Lorg/zbus/net/http/Message;->CLCR:[B

    invoke-virtual {p1, v1}, Ljava/io/OutputStream;->write([B)V

    goto :goto_0

    .line 681
    :cond_0
    sget-object v0, Lorg/zbus/net/http/Message;->CLCR:[B

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 682
    iget-object v0, p0, Lorg/zbus/net/http/Message;->body:[B

    if-eqz v0, :cond_1

    .line 683
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    :cond_1
    return-void
.end method


# virtual methods
.method public asRequest()Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "/"

    .line 187
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->setUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public asRequest(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 0

    .line 183
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public asResponse()Lorg/zbus/net/http/Message;
    .locals 1

    const/16 v0, 0xc8

    .line 171
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    move-result-object v0

    return-object v0
.end method

.method public asResponse(I)Lorg/zbus/net/http/Message;
    .locals 0

    .line 179
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public asResponse(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 0

    .line 175
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public decodeHeaders(Ljava/io/InputStream;)V
    .locals 6

    const/4 v0, 0x0

    .line 363
    :try_start_0
    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 364
    :try_start_1
    new-instance p1, Ljava/io/BufferedReader;

    invoke-direct {p1, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 365
    :try_start_2
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_3
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v0, :cond_0

    .line 382
    :try_start_3
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 385
    :catch_0
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    return-void

    .line 367
    :cond_0
    :try_start_5
    new-instance v2, Lorg/zbus/net/http/Message$Meta;

    invoke-direct {v2, v0}, Lorg/zbus/net/http/Message$Meta;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    .line 369
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_2

    .line 370
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_2

    const/16 v2, 0x3a

    .line 371
    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-ltz v2, :cond_1

    .line 373
    iget-object v3, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v3, v4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    :cond_1
    invoke-virtual {p1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_0

    .line 382
    :cond_2
    :try_start_6
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    .line 385
    :catch_2
    :goto_1
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_7

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_2

    :catchall_0
    move-exception p1

    move-object v5, v0

    move-object v0, p1

    move-object p1, v5

    goto :goto_5

    :catch_4
    move-exception p1

    move-object v5, v0

    move-object v0, p1

    move-object p1, v5

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v1, v0

    move-object v0, p1

    move-object p1, v1

    goto :goto_5

    :catch_5
    move-exception p1

    move-object v1, v0

    move-object v0, p1

    move-object p1, v1

    .line 379
    :goto_2
    :try_start_8
    sget-object v2, Lorg/zbus/net/http/Message;->log:Lorg/zbus/kit/log/Logger;

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lorg/zbus/kit/log/Logger;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz p1, :cond_3

    .line 382
    :try_start_9
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_6

    goto :goto_3

    :catch_6
    nop

    :cond_3
    :goto_3
    if-eqz v1, :cond_4

    goto :goto_1

    :catch_7
    :cond_4
    :goto_4
    return-void

    :catchall_2
    move-exception v0

    :goto_5
    if-eqz p1, :cond_5

    :try_start_a
    invoke-virtual {p1}, Ljava/io/BufferedReader;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_8

    goto :goto_6

    :catch_8
    nop

    :cond_5
    :goto_6
    if-eqz v1, :cond_6

    .line 385
    :try_start_b
    invoke-virtual {v1}, Ljava/io/InputStreamReader;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_9

    :catch_9
    :cond_6
    throw v0
.end method

.method public decodeHeaders([BII)V
    .locals 1

    .line 391
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1, p2, p3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    .line 392
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->decodeHeaders(Ljava/io/InputStream;)V

    .line 394
    :try_start_0
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public getBody()[B
    .locals 2

    .line 258
    iget-object v0, p0, Lorg/zbus/net/http/Message;->body:[B

    const-string v1, "body"

    .line 259
    invoke-virtual {p0, v1}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v0, :cond_0

    if-eqz v1, :cond_0

    .line 261
    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public getBodyAsFile(Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lorg/zbus/net/http/Message;->body:[B

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 321
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 322
    :try_start_1
    iget-object p1, p0, Lorg/zbus/net/http/Message;->body:[B

    invoke-virtual {v1, p1}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 325
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    :cond_1
    throw p1
.end method

.method protected getBodyPrintString()Ljava/lang/String;
    .locals 5

    .line 576
    iget-object v0, p0, Lorg/zbus/net/http/Message;->body:[B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 578
    :cond_0
    array-length v0, v0

    const/16 v1, 0x400

    if-le v0, v1, :cond_1

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v2, Ljava/lang/String;

    iget-object v3, p0, Lorg/zbus/net/http/Message;->body:[B

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4, v1}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 581
    :cond_1
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBodyString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBodyString()Ljava/lang/String;
    .locals 1

    .line 341
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 342
    :cond_0
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getEncoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "UTF-8"

    .line 346
    :cond_1
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getBodyString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBodyString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 350
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 352
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 354
    :catch_0
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([B)V

    return-object p1
.end method

.method public getCmd()Ljava/lang/String;
    .locals 1

    const-string v0, "cmd"

    .line 399
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getDelay()Ljava/lang/String;
    .locals 1

    const-string v0, "delay"

    .line 475
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEncoding()Ljava/lang/String;
    .locals 1

    const-string v0, "encoding"

    .line 467
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getHead(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 234
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getHead(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 238
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    return-object p1
.end method

.method public getHead()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 226
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    const-string v0, "id"

    .line 491
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    const-string v0, "key"

    .line 532
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getKeyGroup()Ljava/lang/String;
    .locals 1

    const-string v0, "key_group"

    .line 539
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMasterMq()Ljava/lang/String;
    .locals 1

    const-string v0, "master_mq"

    .line 547
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMasterToken()Ljava/lang/String;
    .locals 1

    const-string v0, "master_token"

    .line 555
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMethod()Ljava/lang/String;
    .locals 1

    .line 191
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0}, Lorg/zbus/net/http/Message$Meta;->getMethod()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getMq()Ljava/lang/String;
    .locals 1

    const-string v0, "mq"

    .line 514
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginId()Ljava/lang/String;
    .locals 1

    const-string v0, "rawid"

    .line 457
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginStatus()Ljava/lang/String;
    .locals 1

    const-string v0, "reply_code"

    .line 441
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getOriginUrl()Ljava/lang/String;
    .locals 1

    const-string v0, "origin_url"

    .line 449
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRecver()Ljava/lang/String;
    .locals 1

    const-string v0, "recver"

    .line 423
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRemoteAddr()Ljava/lang/String;
    .locals 1

    const-string v0, "remote-addr"

    .line 432
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRequestParam(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 216
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message$Meta;->getRequestParam(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 218
    :cond_0
    invoke-static {p1}, Lorg/zbus/net/http/Message;->urlDecode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getRequestParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 213
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    iget-object v0, v0, Lorg/zbus/net/http/Message$Meta;->requestParams:Ljava/util/Map;

    return-object v0
.end method

.method public getRequestPath()Ljava/lang/String;
    .locals 1

    .line 205
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    iget-object v0, v0, Lorg/zbus/net/http/Message$Meta;->requestPath:Ljava/lang/String;

    return-object v0
.end method

.method public getSender()Ljava/lang/String;
    .locals 1

    const-string v0, "sender"

    .line 414
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServer()Ljava/lang/String;
    .locals 1

    const-string v0, "server"

    .line 407
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStatus()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    iget-object v0, v0, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    return-object v0
.end method

.method public getTopic()Ljava/lang/String;
    .locals 1

    const-string v0, "topic"

    .line 524
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTtl()Ljava/lang/String;
    .locals 1

    const-string v0, "ttl"

    .line 483
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    iget-object v0, v0, Lorg/zbus/net/http/Message$Meta;->url:Ljava/lang/String;

    return-object v0
.end method

.method public invokeSimpleHttp()Lorg/zbus/net/http/Message;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 904
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getServer()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    const-string v1, "http://"

    .line 909
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "%s%s"

    goto :goto_0

    :cond_0
    const-string v1, "http://%s%s"

    :goto_0
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 912
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getUrl()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    aput-object v0, v2, v4

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 913
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 914
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 915
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getHead()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 916
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v5, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 918
    :cond_1
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getMethod()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 920
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v1

    array-length v1, v1

    if-lez v1, :cond_2

    .line 921
    invoke-virtual {v0, v4}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    .line 922
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBody()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/OutputStream;->write([B)V

    .line 925
    :cond_2
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 926
    new-instance v2, Lorg/zbus/net/http/Message;

    invoke-direct {v2}, Lorg/zbus/net/http/Message;-><init>()V

    .line 927
    invoke-virtual {v2, v1}, Lorg/zbus/net/http/Message;->setStatus(I)Lorg/zbus/net/http/Message;

    .line 929
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getHeaderFields()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 930
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_3

    goto :goto_2

    .line 932
    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    const-string v7, "transfer-encoding"

    .line 933
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_2

    .line 937
    :cond_4
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    const/4 v7, 0x0

    .line 939
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-ne v8, v4, :cond_5

    .line 940
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/lang/String;

    goto :goto_5

    .line 941
    :cond_5
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    if-le v8, v4, :cond_8

    const-string v7, "["

    move-object v8, v7

    const/4 v7, 0x0

    .line 943
    :goto_3
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_7

    .line 944
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v4

    if-ne v7, v9, :cond_6

    .line 945
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    .line 947
    :cond_6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ","

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_7
    move-object v7, v8

    .line 951
    :cond_8
    :goto_5
    invoke-virtual {v2, v6, v7}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_2

    .line 953
    :cond_9
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_b

    .line 955
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v5, 0x400

    new-array v5, v5, [B

    .line 958
    :goto_6
    invoke-virtual {v1, v5}, Ljava/io/InputStream;->read([B)I

    move-result v6

    if-ltz v6, :cond_a

    .line 959
    invoke-virtual {v4, v5, v3, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_6

    .line 961
    :cond_a
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    .line 963
    :cond_b
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v2

    .line 906
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "request missing target server"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isAck()Z
    .locals 3

    const-string v0, "ack"

    .line 502
    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->getHead(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 504
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v2, "1"

    .line 505
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "true"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method public isRequest()Z
    .locals 1

    .line 163
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isResponse()Z
    .locals 1

    .line 167
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isStatus200()Z
    .locals 2

    .line 563
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "200"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isStatus404()Z
    .locals 2

    .line 566
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "404"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isStatus406()Z
    .locals 2

    .line 572
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "406"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isStatus500()Z
    .locals 2

    .line 569
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getStatus()Ljava/lang/String;

    move-result-object v0

    const-string v1, "500"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public removeHead(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 254
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public setAck(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "1"

    goto :goto_0

    :cond_0
    const-string p1, "0"

    :goto_0
    const-string v0, "ack"

    .line 509
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setBody(Ljava/io/File;)Lorg/zbus/net/http/Message;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 304
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 305
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result p1

    if-lez p1, :cond_0

    .line 306
    invoke-virtual {v1}, Ljava/io/InputStream;->available()I

    move-result p1

    new-array p1, p1, [B

    iput-object p1, p0, Lorg/zbus/net/http/Message;->body:[B

    .line 307
    iget-object p1, p0, Lorg/zbus/net/http/Message;->body:[B

    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 311
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_1
    throw p1
.end method

.method public setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    .line 285
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getEncoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "UTF-8"

    .line 290
    :cond_0
    :try_start_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p0, v0}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 292
    :catch_0
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public setBody(Ljava/lang/String;Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 0

    .line 278
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p2

    invoke-virtual {p0, p2}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 280
    :catch_0
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public varargs setBody(Ljava/lang/String;[Ljava/lang/Object;)Lorg/zbus/net/http/Message;
    .locals 0

    .line 297
    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    return-object p0
.end method

.method public setBody([B)Lorg/zbus/net/http/Message;
    .locals 3

    if-eqz p1, :cond_0

    .line 269
    array-length v0, p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 271
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content-length"

    invoke-virtual {p0, v1, v0}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    iput-object p1, p0, Lorg/zbus/net/http/Message;->body:[B

    return-object p0
.end method

.method public setCmd(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "cmd"

    .line 402
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setDelay(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "delay"

    .line 478
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setEncoding(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "encoding"

    .line 470
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setHead(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 250
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setHead(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    .line 245
    :cond_0
    iget-object v0, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setHead(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 230
    iput-object p1, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    return-void
.end method

.method public setId(J)V
    .locals 2

    .line 498
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setId(Ljava/lang/String;)V

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-string v0, "id"

    .line 495
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setJsonBody(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 0

    .line 331
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setJsonBody([B)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public setJsonBody([B)Lorg/zbus/net/http/Message;
    .locals 2

    const-string v0, "content-type"

    const-string v1, "application/json"

    .line 335
    invoke-virtual {p0, v0, v1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setBody([B)Lorg/zbus/net/http/Message;

    return-object p0
.end method

.method public setKey(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "key"

    .line 535
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setKeyGroup(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "key_group"

    .line 542
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setMasterMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "master_mq"

    .line 550
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setMasterToken(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "master_token"

    .line 558
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setMethod(Ljava/lang/String;)V
    .locals 1

    .line 195
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message$Meta;->setMethod(Ljava/lang/String;)V

    return-void
.end method

.method public setMq(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "mq"

    .line 518
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setOriginId(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    if-nez p1, :cond_0

    return-object p0

    :cond_0
    const-string v0, "rawid"

    .line 461
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setOriginStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "reply_code"

    .line 444
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setOriginUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "origin_url"

    .line 452
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setRecver(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "recver"

    .line 426
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setRemoteAddr(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "remote-addr"

    .line 435
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setRequestParam(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 221
    invoke-static {p2}, Lorg/zbus/net/http/Message;->urlEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 222
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0, p1, p2}, Lorg/zbus/net/http/Message$Meta;->setRequestParam(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setRequestPath(Ljava/lang/String;)V
    .locals 1

    .line 209
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message$Meta;->setRequestPath(Ljava/lang/String;)V

    return-void
.end method

.method public setSender(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "sender"

    .line 417
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setServer(Ljava/lang/String;)V
    .locals 1

    const-string v0, "server"

    .line 410
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setStatus(I)Lorg/zbus/net/http/Message;
    .locals 2

    .line 159
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lorg/zbus/net/http/Message;->setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;

    move-result-object p1

    return-object p1
.end method

.method public setStatus(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    .line 150
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    iput-object p1, v0, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    return-object p0
.end method

.method public setTopic(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "topic"

    .line 527
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setTtl(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    const-string v0, "ttl"

    .line 486
    invoke-virtual {p0, v0, p1}, Lorg/zbus/net/http/Message;->setHead(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setUrl(Ljava/lang/String;)Lorg/zbus/net/http/Message;
    .locals 1

    .line 144
    iget-object v0, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v0, p1}, Lorg/zbus/net/http/Message$Meta;->setUrl(Ljava/lang/String;)V

    .line 145
    iget-object p1, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    const/4 v0, 0x0

    iput-object v0, p1, Lorg/zbus/net/http/Message$Meta;->status:Ljava/lang/String;

    return-object p0
.end method

.method public toBytes()[B
    .locals 1

    .line 609
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 611
    :try_start_0
    invoke-direct {p0, v0}, Lorg/zbus/net/http/Message;->writeTo(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 615
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    return-object v0

    :catch_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 590
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 591
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/zbus/net/http/Message;->meta:Lorg/zbus/net/http/Message$Meta;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\r\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 593
    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 594
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 596
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 597
    iget-object v4, p0, Lorg/zbus/net/http/Message;->head:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 598
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 600
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 601
    invoke-virtual {p0}, Lorg/zbus/net/http/Message;->getBodyPrintString()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 603
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 605
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
