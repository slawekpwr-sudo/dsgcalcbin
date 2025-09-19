.class public Lredis/clients/jedis/BinaryJedis;
.super Ljava/lang/Object;
.source "BinaryJedis.java"

# interfaces
.implements Lredis/clients/jedis/BasicCommands;
.implements Lredis/clients/jedis/BinaryJedisCommands;
.implements Lredis/clients/jedis/MultiKeyBinaryCommands;
.implements Lredis/clients/jedis/AdvancedBinaryJedisCommands;
.implements Lredis/clients/jedis/BinaryScriptingCommands;
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lredis/clients/jedis/BinaryJedis$SetFromList;
    }
.end annotation


# instance fields
.field protected client:Lredis/clients/jedis/Client;

.field protected pipeline:Lredis/clients/jedis/Pipeline;

.field protected transaction:Lredis/clients/jedis/Transaction;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 32
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0}, Lredis/clients/jedis/Client;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 36
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    .line 37
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, "redis"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 38
    invoke-direct {p0, v0}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;)V

    goto :goto_0

    .line 40
    :cond_0
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    :goto_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 45
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1, p2}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 59
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1, p2}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 60
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 61
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;III)V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 80
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1, p2}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;I)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 81
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 82
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p4}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 87
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1, p2, p5}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZ)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 88
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 89
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p4}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 9

    move-object v0, p0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    .line 27
    iput-object v1, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v1, v0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v1, v0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 95
    new-instance v1, Lredis/clients/jedis/Client;

    move-object v2, v1

    move-object v3, p1

    move v4, p2

    move v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-direct/range {v2 .. v8}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    iput-object v1, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 96
    iget-object v1, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move v2, p3

    invoke-virtual {v1, p3}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 97
    iget-object v1, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move v2, p4

    invoke-virtual {v1, p4}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZ)V
    .locals 1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 65
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1, p2, p4}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZ)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 66
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 67
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 8

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 73
    new-instance v0, Lredis/clients/jedis/Client;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 74
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 75
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 49
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-direct {v0, p1, p2, p3}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZ)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 8

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 55
    new-instance v0, Lredis/clients/jedis/Client;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;)V
    .locals 1

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 111
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;)V

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;I)V
    .locals 1

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 120
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;)V

    .line 121
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 122
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;II)V
    .locals 1

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 133
    invoke-direct {p0, p1}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;)V

    .line 134
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 135
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;IILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 141
    invoke-direct {p0, p1, p4, p5, p6}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    .line 142
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 143
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p3}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;ILjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 127
    invoke-direct {p0, p1, p3, p4, p5}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    .line 128
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 129
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    return-void
.end method

.method public constructor <init>(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 1

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 116
    invoke-direct {p0, p1, p2, p3, p4}, Lredis/clients/jedis/BinaryJedis;->initializeClientFromURI(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Lredis/clients/jedis/JedisShardInfo;)V
    .locals 8

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 28
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 29
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 101
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getPort()I

    move-result v3

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getSsl()Z

    move-result v4

    .line 102
    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v5

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getSslParameters()Ljavax/net/ssl/SSLParameters;

    move-result-object v6

    .line 103
    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;

    move-result-object v7

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 104
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getConnectionTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->setConnectionTimeout(I)V

    .line 105
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getSoTimeout()I

    move-result v1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->setSoTimeout(I)V

    .line 106
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->setPassword(Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/JedisShardInfo;->getDb()I

    move-result p1

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lredis/clients/jedis/Client;->setDb(J)V

    return-void
.end method

.method private getArgsAddTimeout(I[[B)[[B
    .locals 4

    .line 1976
    array-length v0, p2

    add-int/lit8 v1, v0, 0x1

    .line 1977
    new-array v1, v1, [[B

    const/4 v2, 0x0

    :goto_0
    if-eq v2, v0, :cond_0

    .line 1979
    aget-object v3, p2, v2

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1981
    :cond_0
    invoke-static {p1}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p1

    aput-object p1, v1, v0

    return-object v1
.end method

.method private getBinaryTupledSet()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2404
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2405
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    .line 2406
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2407
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0

    .line 2409
    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3}, Ljava/util/LinkedHashSet;-><init>(IF)V

    .line 2410
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2411
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2412
    new-instance v2, Lredis/clients/jedis/Tuple;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    invoke-static {v4}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lredis/clients/jedis/Tuple;-><init>([BLjava/lang/Double;)V

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method protected static getParamsWithBinary(Ljava/util/List;Ljava/util/List;)[[B
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)[[B"
        }
    .end annotation

    .line 3099
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    .line 3100
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int v2, v0, v1

    .line 3101
    new-array v2, v2, [[B

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v0, :cond_0

    .line 3104
    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v3, v1, :cond_1

    add-int p0, v0, v3

    .line 3107
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    aput-object v4, v2, p0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    return-object v2
.end method

.method private initializeClientFromURI(Ljava/net/URI;)V
    .locals 5

    .line 147
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 152
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v2

    invoke-virtual {p1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    const-string v4, "rediss"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZ)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 154
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 156
    iget-object v1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v1, v0}, Lredis/clients/jedis/Client;->auth(Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    .line 160
    :cond_0
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result p1

    if-lez p1, :cond_1

    .line 162
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->select(I)V

    .line 163
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    .line 164
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lredis/clients/jedis/Client;->setDb(J)V

    :cond_1
    return-void

    .line 148
    :cond_2
    new-instance v0, Lredis/clients/jedis/exceptions/InvalidURIException;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 149
    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v1, v2

    const-string p1, "Cannot open Redis connection due invalid URI. %s"

    .line 148
    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lredis/clients/jedis/exceptions/InvalidURIException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private initializeClientFromURI(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 8

    .line 170
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 175
    new-instance v0, Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v3

    invoke-virtual {p1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v4, "rediss"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    move-object v1, v0

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v1 .. v7}, Lredis/clients/jedis/Client;-><init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    .line 178
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 180
    iget-object p3, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p3, p2}, Lredis/clients/jedis/Client;->auth(Ljava/lang/String;)V

    .line 181
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    .line 184
    :cond_0
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result p1

    if-lez p1, :cond_1

    .line 186
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2, p1}, Lredis/clients/jedis/Client;->select(I)V

    .line 187
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    .line 188
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    int-to-long p3, p1

    invoke-virtual {p2, p3, p4}, Lredis/clients/jedis/Client;->setDb(J)V

    :cond_1
    return-void

    .line 171
    :cond_2
    new-instance p2, Lredis/clients/jedis/exceptions/InvalidURIException;

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 p4, 0x0

    .line 172
    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, p4

    const-string p1, "Cannot open Redis connection due invalid URI. %s"

    .line 171
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lredis/clients/jedis/exceptions/InvalidURIException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public append([B[B)Ljava/lang/Long;
    .locals 1

    .line 797
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 798
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->append([B[B)V

    .line 799
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public auth(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2137
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2138
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->auth(Ljava/lang/String;)V

    .line 2139
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public bgrewriteaof()Ljava/lang/String;
    .locals 1

    .line 2731
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->bgrewriteaof()V

    .line 2732
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bgsave()Ljava/lang/String;
    .locals 1

    .line 2712
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->bgsave()V

    .line 2713
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bitcount([B)Ljava/lang/Long;
    .locals 1

    .line 3210
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->bitcount([B)V

    .line 3211
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitcount([BJJ)Ljava/lang/Long;
    .locals 6

    .line 3215
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->bitcount([BJJ)V

    .line 3216
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitfield([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 3613
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3614
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->bitfield([B[[B)V

    .line 3615
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs bitop(Lredis/clients/jedis/BitOP;[B[[B)Ljava/lang/Long;
    .locals 1

    .line 3220
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitop(Lredis/clients/jedis/BitOP;[B[[B)V

    .line 3221
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitpos([BZ)Ljava/lang/Long;
    .locals 1

    .line 3044
    new-instance v0, Lredis/clients/jedis/BitPosParams;

    invoke-direct {v0}, Lredis/clients/jedis/BitPosParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/BinaryJedis;->bitpos([BZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bitpos([BZLredis/clients/jedis/BitPosParams;)Ljava/lang/Long;
    .locals 1

    .line 3048
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->bitpos([BZLredis/clients/jedis/BitPosParams;)V

    .line 3049
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop(I[[B)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1972
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryJedis;->getArgsAddTimeout(I[[B)[[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedis;->blpop([[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public blpop([B)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 2091
    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryJedis;->blpop([[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs blpop([[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 2103
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2104
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->blpop([[B)V

    .line 2105
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 2107
    :try_start_0
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2109
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public varargs brpop(I[[B)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 2083
    invoke-direct {p0, p1, p2}, Lredis/clients/jedis/BinaryJedis;->getArgsAddTimeout(I[[B)[[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedis;->brpop([[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public brpop([B)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 2099
    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryJedis;->brpop([[B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs brpop([[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 2114
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2115
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->brpop([[B)V

    .line 2116
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 2118
    :try_start_0
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2120
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public brpoplpush([B[BI)[B
    .locals 1

    .line 3006
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->brpoplpush([B[BI)V

    .line 3007
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 3009
    :try_start_0
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3011
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method protected checkIsInMultiOrPipeline()V
    .locals 2

    .line 1757
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->isInMulti()Z

    move-result v0

    if-nez v0, :cond_2

    .line 1760
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lredis/clients/jedis/Pipeline;->hasPipelinedResponse()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1761
    :cond_0
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v1, "Cannot use Jedis when in Pipeline. Please use Pipeline or reset jedis state ."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void

    .line 1758
    :cond_2
    new-instance v0, Lredis/clients/jedis/exceptions/JedisDataException;

    const-string v1, "Cannot use Jedis when in Multi. Please use Transation or reset jedis state."

    invoke-direct {v0, v1}, Lredis/clients/jedis/exceptions/JedisDataException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public clientGetname()Ljava/lang/String;
    .locals 1

    .line 3298
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3299
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clientGetname()V

    .line 3300
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clientKill([B)Ljava/lang/String;
    .locals 1

    .line 3292
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3293
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clientKill([B)V

    .line 3294
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public clientList()Ljava/lang/String;
    .locals 1

    .line 3304
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3305
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->clientList()V

    .line 3306
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public clientSetname([B)Ljava/lang/String;
    .locals 1

    .line 3310
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3311
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->clientSetname([B)V

    .line 3312
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .locals 1

    .line 1807
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->close()V

    return-void
.end method

.method public configGet([B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 2895
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->configGet([B)V

    .line 2896
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public configResetStat()Ljava/lang/String;
    .locals 1

    .line 2904
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->configResetStat()V

    .line 2905
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public configSet([B[B)[B
    .locals 1

    .line 2938
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->configSet([B[B)V

    .line 2939
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public connect()V
    .locals 1

    .line 1767
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->connect()V

    return-void
.end method

.method public dbSize()Ljava/lang/Long;
    .locals 1

    .line 407
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 408
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->dbSize()V

    .line 409
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public debug(Lredis/clients/jedis/DebugParams;)Ljava/lang/String;
    .locals 1

    .line 2990
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->debug(Lredis/clients/jedis/DebugParams;)V

    .line 2991
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public decr([B)Ljava/lang/Long;
    .locals 1

    .line 706
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 707
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->decr([B)V

    .line 708
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public decrBy([BJ)Ljava/lang/Long;
    .locals 1

    .line 683
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 684
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->decrBy([BJ)V

    .line 685
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public del([B)Ljava/lang/Long;
    .locals 3

    .line 296
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 297
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x1

    new-array v1, v1, [[B

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Client;->del([[B)V

    .line 298
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs del([[B)Ljava/lang/Long;
    .locals 1

    .line 290
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 291
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->del([[B)V

    .line 292
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public disconnect()V
    .locals 1

    .line 1771
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->disconnect()V

    return-void
.end method

.method public dump([B)[B
    .locals 1

    .line 3225
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3226
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->dump([B)V

    .line 3227
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public echo([B)[B
    .locals 1

    .line 2979
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->echo([B)V

    .line 2980
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public eval([B)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [[B

    .line 3127
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/BinaryJedis;->eval([BI[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval([BI[[B)Ljava/lang/Object;
    .locals 0

    .line 3123
    invoke-static {p2}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object p2

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->eval([B[B[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public eval([BLjava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 3095
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Lredis/clients/jedis/Protocol;->toByteArray(I)[B

    move-result-object v0

    invoke-static {p2, p3}, Lredis/clients/jedis/BinaryJedis;->getParamsWithBinary(Ljava/util/List;Ljava/util/List;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lredis/clients/jedis/BinaryJedis;->eval([B[B[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs eval([B[B[[B)Ljava/lang/Object;
    .locals 1

    .line 3113
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 3115
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->eval([B[B[[B)V

    .line 3116
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getOne()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3118
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public evalsha([B)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [[B

    const/4 v1, 0x1

    .line 3131
    invoke-virtual {p0, p1, v1, v0}, Lredis/clients/jedis/BinaryJedis;->evalsha([BI[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public varargs evalsha([BI[[B)Ljava/lang/Object;
    .locals 1

    .line 3139
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 3141
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->evalsha([BI[[B)V

    .line 3142
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getOne()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3144
    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-object p1

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public evalsha([BLjava/util/List;Ljava/util/List;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/List<",
            "[B>;",
            "Ljava/util/List<",
            "[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 3135
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {p2, p3}, Lredis/clients/jedis/BinaryJedis;->getParamsWithBinary(Ljava/util/List;Ljava/util/List;)[[B

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lredis/clients/jedis/BinaryJedis;->evalsha([BI[[B)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public exists([B)Ljava/lang/Boolean;
    .locals 8

    .line 277
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 278
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    const/4 v1, 0x1

    new-array v2, v1, [[B

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v2}, Lredis/clients/jedis/Client;->exists([[B)V

    .line 279
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v6, 0x1

    cmp-long p1, v4, v6

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public varargs exists([[B)Ljava/lang/Long;
    .locals 1

    .line 264
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 265
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->exists([[B)V

    .line 266
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public expire([BI)Ljava/lang/Long;
    .locals 1

    .line 434
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 435
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->expire([BI)V

    .line 436
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public expireAt([BJ)Ljava/lang/Long;
    .locals 1

    .line 494
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 495
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->expireAt([BJ)V

    .line 496
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public flushAll()Ljava/lang/String;
    .locals 1

    .line 551
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 552
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flushAll()V

    .line 553
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public flushDB()Ljava/lang/String;
    .locals 1

    .line 321
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 322
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->flushDB()V

    .line 323
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public geoadd([BDD[B)Ljava/lang/Long;
    .locals 7

    .line 3438
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3439
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->geoadd([BDD[B)V

    .line 3440
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geoadd([BLjava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 3445
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3446
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geoadd([BLjava/util/Map;)V

    .line 3447
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public geodist([B[B[B)Ljava/lang/Double;
    .locals 1

    .line 3452
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3453
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->geodist([B[B[B)V

    .line 3454
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3455
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public geodist([B[B[BLredis/clients/jedis/GeoUnit;)Ljava/lang/Double;
    .locals 1

    .line 3460
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3461
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->geodist([B[B[BLredis/clients/jedis/GeoUnit;)V

    .line 3462
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3463
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public varargs geohash([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 3468
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3469
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geohash([B[[B)V

    .line 3470
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public varargs geopos([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoCoordinate;",
            ">;"
        }
    .end annotation

    .line 3475
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3476
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->geopos([B[[B)V

    .line 3477
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEO_COORDINATE_LIST:Lredis/clients/jedis/Builder;

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 3483
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3484
    iget-object v1, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    invoke-virtual/range {v1 .. v9}, Lredis/clients/jedis/Client;->georadius([BDDDLredis/clients/jedis/GeoUnit;)V

    .line 3485
    sget-object v1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object v2, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    move-object v0, p0

    .line 3491
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3492
    iget-object v1, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-wide/from16 v7, p6

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-virtual/range {v1 .. v10}, Lredis/clients/jedis/Client;->georadius([BDDDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 3493
    sget-object v1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object v2, v0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 3499
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3500
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;)V

    .line 3501
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BD",
            "Lredis/clients/jedis/GeoUnit;",
            "Lredis/clients/jedis/params/geo/GeoRadiusParam;",
            ")",
            "Ljava/util/List<",
            "Lredis/clients/jedis/GeoRadiusResponse;",
            ">;"
        }
    .end annotation

    .line 3507
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3508
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->georadiusByMember([B[BDLredis/clients/jedis/GeoUnit;Lredis/clients/jedis/params/geo/GeoRadiusParam;)V

    .line 3509
    sget-object p1, Lredis/clients/jedis/BuilderFactory;->GEORADIUS_WITH_PARAMS_RESULT:Lredis/clients/jedis/Builder;

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p2

    invoke-virtual {p1, p2}, Lredis/clients/jedis/Builder;->build(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public get([B)[B
    .locals 1

    .line 242
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 243
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->get([B)V

    .line 244
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public getClient()Lredis/clients/jedis/Client;
    .locals 1

    .line 2995
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    return-object v0
.end method

.method public getDB()Ljava/lang/Long;
    .locals 1

    .line 3086
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getDB()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getSet([B[B)[B
    .locals 1

    .line 567
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 568
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->getSet([B[B)V

    .line 569
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public getbit([BJ)Ljava/lang/Boolean;
    .locals 2

    .line 3039
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->getbit([BJ)V

    .line 3040
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long p3, p1, v0

    if-nez p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getrange([BJJ)[B
    .locals 6

    .line 3058
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->getrange([BJJ)V

    .line 3059
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public varargs hdel([B[[B)Ljava/lang/Long;
    .locals 1

    .line 973
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 974
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hdel([B[[B)V

    .line 975
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hexists([B[B)Ljava/lang/Boolean;
    .locals 3

    .line 958
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 959
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hexists([B[B)V

    .line 960
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public hget([B[B)[B
    .locals 1

    .line 853
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 854
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hget([B[B)V

    .line 855
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public hgetAll([B)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Map<",
            "[B[B>;"
        }
    .end annotation

    .line 1026
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1027
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hgetAll([B)V

    .line 1028
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    .line 1029
    new-instance v0, Lredis/clients/util/JedisByteHashMap;

    invoke-direct {v0}, Lredis/clients/util/JedisByteHashMap;-><init>()V

    .line 1030
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 1031
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1032
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public hincrBy([B[BJ)Ljava/lang/Long;
    .locals 1

    .line 922
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 923
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrBy([B[BJ)V

    .line 924
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hincrByFloat([B[BD)Ljava/lang/Double;
    .locals 1

    .line 944
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 945
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->hincrByFloat([B[BD)V

    .line 946
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 947
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public hkeys([B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1000
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1001
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hkeys([B)V

    .line 1002
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public hlen([B)Ljava/lang/Long;
    .locals 1

    .line 987
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 988
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hlen([B)V

    .line 989
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs hmget([B[[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 902
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 903
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmget([B[[B)V

    .line 904
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hmset([BLjava/util/Map;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B[B>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 884
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 885
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->hmset([BLjava/util/Map;)V

    .line 886
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public hscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 3382
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/BinaryJedis;->hscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public hscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Ljava/util/Map$Entry<",
            "[B[B>;>;"
        }
    .end annotation

    .line 3388
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3389
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hscan([B[BLredis/clients/jedis/ScanParams;)V

    .line 3390
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 3391
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    check-cast p2, [B

    .line 3392
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3393
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3394
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 3395
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3396
    new-instance v0, Ljava/util/AbstractMap$SimpleEntry;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/util/AbstractMap$SimpleEntry;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3398
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>([BLjava/util/List;)V

    return-object p1
.end method

.method public hset([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 837
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 838
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hset([B[B[B)V

    .line 839
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public hsetnx([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 868
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 869
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->hsetnx([B[B[B)V

    .line 870
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic hvals([B)Ljava/util/Collection;
    .locals 0

    .line 25
    invoke-virtual {p0, p1}, Lredis/clients/jedis/BinaryJedis;->hvals([B)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public hvals([B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1013
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1014
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->hvals([B)V

    .line 1015
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public incr([B)Ljava/lang/Long;
    .locals 1

    .line 779
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 780
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->incr([B)V

    .line 781
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrBy([BJ)Ljava/lang/Long;
    .locals 1

    .line 730
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 731
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrBy([BJ)V

    .line 732
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public incrByFloat([BD)Ljava/lang/Double;
    .locals 1

    .line 755
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 756
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->incrByFloat([BD)V

    .line 757
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 758
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public info()Ljava/lang/String;
    .locals 1

    .line 2806
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->info()V

    .line 2807
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public info(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 2811
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->info(Ljava/lang/String;)V

    .line 2812
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public isConnected()Z
    .locals 1

    .line 2943
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->isConnected()Z

    move-result v0

    return v0
.end method

.method public keys([B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 355
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 356
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->keys([B)V

    .line 357
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public lastsave()Ljava/lang/Long;
    .locals 1

    .line 2744
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->lastsave()V

    .line 2745
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public lindex([BJ)[B
    .locals 1

    .line 1180
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1181
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->lindex([BJ)V

    .line 1182
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)Ljava/lang/Long;
    .locals 1

    .line 2985
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->linsert([BLredis/clients/jedis/BinaryClient$LIST_POSITION;[B[B)V

    .line 2986
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public llen([B)Ljava/lang/Long;
    .locals 1

    .line 1084
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1085
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->llen([B)V

    .line 1086
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lpop([B)[B
    .locals 1

    .line 1242
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1243
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->lpop([B)V

    .line 1244
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public varargs lpush([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1069
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1070
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpush([B[[B)V

    .line 1071
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs lpushx([B[[B)Ljava/lang/Long;
    .locals 1

    .line 2956
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->lpushx([B[[B)V

    .line 2957
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lrange([BJJ)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1122
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1123
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->lrange([BJJ)V

    .line 1124
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public lrem([BJ[B)Ljava/lang/Long;
    .locals 1

    .line 1226
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1227
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lrem([BJ[B)V

    .line 1228
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public lset([BJ[B)Ljava/lang/String;
    .locals 1

    .line 1205
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1206
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->lset([BJ[B)V

    .line 1207
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ltrim([BJJ)Ljava/lang/String;
    .locals 6

    .line 1158
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1159
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->ltrim([BJJ)V

    .line 1160
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs mget([[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 582
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 583
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mget([[B)V

    .line 584
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public migrate([BI[BII)Ljava/lang/String;
    .locals 6

    .line 3323
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3324
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->migrate([BI[BII)V

    .line 3325
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public monitor(Lredis/clients/jedis/JedisMonitor;)V
    .locals 1

    .line 2824
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->monitor()V

    .line 2825
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    .line 2826
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0}, Lredis/clients/jedis/JedisMonitor;->proceed(Lredis/clients/jedis/Client;)V

    return-void
.end method

.method public move([BI)Ljava/lang/Long;
    .locals 1

    .line 540
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 541
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->move([BI)V

    .line 542
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs mset([[B)Ljava/lang/String;
    .locals 1

    .line 636
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 637
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->mset([[B)V

    .line 638
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs msetnx([[B)Ljava/lang/Long;
    .locals 1

    .line 659
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 660
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->msetnx([[B)V

    .line 661
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public multi(Lredis/clients/jedis/TransactionBlock;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/TransactionBlock;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1750
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0}, Lredis/clients/jedis/TransactionBlock;->setClient(Lredis/clients/jedis/Client;)V

    .line 1751
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->multi()V

    .line 1752
    invoke-virtual {p1}, Lredis/clients/jedis/TransactionBlock;->execute()V

    .line 1753
    invoke-virtual {p1}, Lredis/clients/jedis/TransactionBlock;->exec()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public multi()Lredis/clients/jedis/Transaction;
    .locals 2

    .line 1737
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->multi()V

    .line 1738
    new-instance v0, Lredis/clients/jedis/Transaction;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-direct {v0, v1}, Lredis/clients/jedis/Transaction;-><init>(Lredis/clients/jedis/Client;)V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 1739
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    return-object v0
.end method

.method public objectEncoding([B)[B
    .locals 1

    .line 3200
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectEncoding([B)V

    .line 3201
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public objectIdletime([B)Ljava/lang/Long;
    .locals 1

    .line 3205
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectIdletime([B)V

    .line 3206
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public objectRefcount([B)Ljava/lang/Long;
    .locals 1

    .line 3195
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->objectRefcount([B)V

    .line 3196
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public persist([B)Ljava/lang/Long;
    .locals 1

    .line 2969
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->persist([B)V

    .line 2970
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire(Ljava/lang/String;J)Ljava/lang/Long;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 465
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 466
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpire(Ljava/lang/String;J)V

    .line 467
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire([BI)Ljava/lang/Long;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 3238
    invoke-virtual {p0, p1, v0, v1}, Lredis/clients/jedis/BinaryJedis;->pexpire([BJ)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpire([BJ)Ljava/lang/Long;
    .locals 1

    .line 3242
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3243
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpire([BJ)V

    .line 3244
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pexpireAt([BJ)Ljava/lang/Long;
    .locals 1

    .line 3248
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3249
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->pexpireAt([BJ)V

    .line 3250
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfadd([B[[B)Ljava/lang/Long;
    .locals 1

    .line 3341
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3342
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfadd([B[[B)V

    .line 3343
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public pfcount([B)J
    .locals 2

    .line 3348
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3349
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount([B)V

    .line 3350
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public varargs pfcount([[B)Ljava/lang/Long;
    .locals 1

    .line 3362
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3363
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pfcount([[B)V

    .line 3364
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs pfmerge([B[[B)Ljava/lang/String;
    .locals 1

    .line 3355
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3356
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->pfmerge([B[[B)V

    .line 3357
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public ping()Ljava/lang/String;
    .locals 1

    .line 194
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 195
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->ping()V

    .line 196
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public pipelined(Lredis/clients/jedis/PipelineBlock;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lredis/clients/jedis/PipelineBlock;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2150
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0}, Lredis/clients/jedis/PipelineBlock;->setClient(Lredis/clients/jedis/Client;)V

    .line 2151
    invoke-virtual {p1}, Lredis/clients/jedis/PipelineBlock;->execute()V

    .line 2152
    invoke-virtual {p1}, Lredis/clients/jedis/PipelineBlock;->syncAndReturnAll()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public pipelined()Lredis/clients/jedis/Pipeline;
    .locals 2

    .line 2156
    new-instance v0, Lredis/clients/jedis/Pipeline;

    invoke-direct {v0}, Lredis/clients/jedis/Pipeline;-><init>()V

    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    .line 2157
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    iget-object v1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, v1}, Lredis/clients/jedis/Pipeline;->setClient(Lredis/clients/jedis/Client;)V

    .line 2158
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    return-object v0
.end method

.method public psetex([BI[B)Ljava/lang/String;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    int-to-long v0, p2

    .line 3261
    invoke-virtual {p0, p1, v0, v1, p3}, Lredis/clients/jedis/BinaryJedis;->psetex([BJ[B)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public psetex([BJ[B)Ljava/lang/String;
    .locals 1

    .line 3273
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3274
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->psetex([BJ[B)V

    .line 3275
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public varargs psubscribe(Lredis/clients/jedis/BinaryJedisPubSub;[[B)V
    .locals 1

    .line 3077
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 3079
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0, p2}, Lredis/clients/jedis/BinaryJedisPubSub;->proceedWithPatterns(Lredis/clients/jedis/Client;[[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3081
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public pttl([B)Ljava/lang/Long;
    .locals 1

    .line 3254
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3255
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->pttl([B)V

    .line 3256
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public publish([B[B)Ljava/lang/Long;
    .locals 1

    .line 3063
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->publish([B[B)V

    .line 3064
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public quit()Ljava/lang/String;
    .locals 1

    .line 251
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 252
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->quit()V

    .line 253
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public randomBinaryKey()[B
    .locals 1

    .line 368
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 369
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->randomKey()V

    .line 370
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object v0

    return-object v0
.end method

.method public rename([B[B)Ljava/lang/String;
    .locals 1

    .line 383
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 384
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rename([B[B)V

    .line 385
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public renamenx([B[B)Ljava/lang/Long;
    .locals 1

    .line 397
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 398
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->renamenx([B[B)V

    .line 399
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public resetState()V
    .locals 1

    .line 1775
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1776
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    if-eqz v0, :cond_0

    .line 1777
    invoke-virtual {v0}, Lredis/clients/jedis/Transaction;->clear()V

    .line 1780
    :cond_0
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    if-eqz v0, :cond_1

    .line 1781
    invoke-virtual {v0}, Lredis/clients/jedis/Pipeline;->clear()V

    .line 1784
    :cond_1
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->isInWatch()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1785
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->unwatch()Ljava/lang/String;

    .line 1788
    :cond_2
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->resetState()V

    :cond_3
    const/4 v0, 0x0

    .line 1791
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->transaction:Lredis/clients/jedis/Transaction;

    .line 1792
    iput-object v0, p0, Lredis/clients/jedis/BinaryJedis;->pipeline:Lredis/clients/jedis/Pipeline;

    return-void
.end method

.method public restore([BI[B)Ljava/lang/String;
    .locals 1

    .line 3231
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3232
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->restore([BI[B)V

    .line 3233
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public rpop([B)[B
    .locals 1

    .line 1258
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1259
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->rpop([B)V

    .line 1260
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public rpoplpush([B[B)[B
    .locals 1

    .line 1279
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1280
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpoplpush([B[B)V

    .line 1281
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public varargs rpush([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1051
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1052
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpush([B[[B)V

    .line 1053
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs rpushx([B[[B)Ljava/lang/Long;
    .locals 1

    .line 2974
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->rpushx([B[[B)V

    .line 2975
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs sadd([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1296
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1297
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sadd([B[[B)V

    .line 1298
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public save()Ljava/lang/String;
    .locals 1

    .line 2699
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->save()V

    .line 2700
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public scan([B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 3368
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, v0}, Lredis/clients/jedis/BinaryJedis;->scan([BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public scan([BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 3372
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3373
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->scan([BLredis/clients/jedis/ScanParams;)V

    .line 3374
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 3375
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    check-cast p2, [B

    const/4 v0, 0x1

    .line 3376
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3377
    new-instance v0, Lredis/clients/jedis/ScanResult;

    invoke-direct {v0, p2, p1}, Lredis/clients/jedis/ScanResult;-><init>([BLjava/util/List;)V

    return-object v0
.end method

.method public scard([B)Ljava/lang/Long;
    .locals 1

    .line 1387
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1388
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scard([B)V

    .line 1389
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public scriptExists([B)Ljava/lang/Long;
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [[B

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 3156
    invoke-virtual {p0, v0}, Lredis/clients/jedis/BinaryJedis;->scriptExists([[B)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    return-object p1
.end method

.method public varargs scriptExists([[B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 3160
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scriptExists([[B)V

    .line 3161
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public scriptFlush()Ljava/lang/String;
    .locals 1

    .line 3149
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->scriptFlush()V

    .line 3150
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public scriptKill()Ljava/lang/String;
    .locals 1

    .line 3170
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->scriptKill()V

    .line 3171
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public scriptLoad([B)[B
    .locals 1

    .line 3165
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->scriptLoad([B)V

    .line 3166
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public varargs sdiff([[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1499
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1500
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sdiff([[B)V

    .line 1501
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public varargs sdiffstore([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1512
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1513
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sdiffstore([B[[B)V

    .line 1514
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public select(I)Ljava/lang/String;
    .locals 4

    .line 521
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 522
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->select(I)V

    .line 523
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    .line 524
    iget-object v1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    int-to-long v2, p1

    invoke-virtual {v1, v2, v3}, Lredis/clients/jedis/Client;->setDb(J)V

    return-object v0
.end method

.method public set([B[B)Ljava/lang/String;
    .locals 1

    .line 209
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 210
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->set([B[B)V

    .line 211
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B)Ljava/lang/String;
    .locals 1

    .line 3279
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3280
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->set([B[B[B)V

    .line 3281
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B[BI)Ljava/lang/String;
    .locals 6

    .line 3286
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3287
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->set([B[B[B[BI)V

    .line 3288
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public set([B[B[B[BJ)Ljava/lang/String;
    .locals 7

    .line 227
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 228
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lredis/clients/jedis/Client;->set([B[B[B[BJ)V

    .line 229
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setbit([BJZ)Ljava/lang/Boolean;
    .locals 1

    .line 3023
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit([BJZ)V

    .line 3024
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 p3, 0x1

    cmp-long v0, p1, p3

    if-nez v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setbit([BJ[B)Ljava/lang/Boolean;
    .locals 1

    .line 3028
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setbit([BJ[B)V

    .line 3029
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 p3, 0x1

    cmp-long v0, p1, p3

    if-nez v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public setex([BI[B)Ljava/lang/String;
    .locals 1

    .line 614
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 615
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->setex([BI[B)V

    .line 616
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setnx([B[B)Ljava/lang/Long;
    .locals 1

    .line 597
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 598
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->setnx([B[B)V

    .line 599
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public setrange([BJ[B)Ljava/lang/Long;
    .locals 1

    .line 3053
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->setrange([BJ[B)V

    .line 3054
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public shutdown()Ljava/lang/String;
    .locals 1

    .line 2759
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->shutdown()V

    .line 2762
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lredis/clients/jedis/exceptions/JedisException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public varargs sinter([[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1423
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1424
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sinter([[B)V

    .line 1425
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public varargs sinterstore([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1439
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1440
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sinterstore([B[[B)V

    .line 1441
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sismember([B[B)Ljava/lang/Boolean;
    .locals 3

    .line 1402
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1403
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sismember([B[B)V

    .line 1404
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-nez v2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public slaveof(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 2851
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->slaveof(Ljava/lang/String;I)V

    .line 2852
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public slaveofNoOne()Ljava/lang/String;
    .locals 1

    .line 2856
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->slaveofNoOne()V

    .line 2857
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public slowlogGetBinary()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 3185
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->slowlogGet()V

    .line 3186
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public slowlogGetBinary(J)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 3190
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->slowlogGet(J)V

    .line 3191
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public slowlogLen()Ljava/lang/Long;
    .locals 1

    .line 3180
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->slowlogLen()V

    .line 3181
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public slowlogReset()Ljava/lang/String;
    .locals 1

    .line 3175
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->slowlogReset()V

    .line 3176
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public smembers([B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1310
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1311
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->smembers([B)V

    .line 1312
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public smove([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 1374
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1375
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->smove([B[B[B)V

    .line 1376
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;[B)Ljava/lang/Long;
    .locals 1

    .line 1996
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1997
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sort([BLredis/clients/jedis/SortingParams;[B)V

    .line 1998
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sort([B[B)Ljava/lang/Long;
    .locals 1

    .line 2015
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2016
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort([B[B)V

    .line 2017
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sort([B)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1824
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1825
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sort([B)V

    .line 1826
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public sort([BLredis/clients/jedis/SortingParams;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lredis/clients/jedis/SortingParams;",
            ")",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1904
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1905
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sort([BLredis/clients/jedis/SortingParams;)V

    .line 1906
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public spop([BJ)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1349
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1350
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->spop([BJ)V

    .line 1351
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public spop([B)[B
    .locals 1

    .line 1343
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1344
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->spop([B)V

    .line 1345
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public srandmember([BI)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "[B>;"
        }
    .end annotation

    .line 1534
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1535
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srandmember([BI)V

    .line 1536
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public srandmember([B)[B
    .locals 1

    .line 1528
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1529
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->srandmember([B)V

    .line 1530
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public varargs srem([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1326
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1327
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->srem([B[[B)V

    .line 1328
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 3403
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/BinaryJedis;->sscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public sscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "[B>;"
        }
    .end annotation

    .line 3408
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3409
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->sscan([B[BLredis/clients/jedis/ScanParams;)V

    .line 3410
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 3411
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    check-cast p2, [B

    const/4 p3, 0x1

    .line 3412
    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3413
    new-instance p3, Lredis/clients/jedis/ScanResult;

    invoke-direct {p3, p2, p1}, Lredis/clients/jedis/ScanResult;-><init>([BLjava/util/List;)V

    return-object p3
.end method

.method public strlen([B)Ljava/lang/Long;
    .locals 1

    .line 2947
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->strlen([B)V

    .line 2948
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs subscribe(Lredis/clients/jedis/BinaryJedisPubSub;[[B)V
    .locals 1

    .line 3068
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->setTimeoutInfinite()V

    .line 3070
    :try_start_0
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1, v0, p2}, Lredis/clients/jedis/BinaryJedisPubSub;->proceed(Lredis/clients/jedis/Client;[[B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3072
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p2, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p2}, Lredis/clients/jedis/Client;->rollbackTimeout()V

    throw p1
.end method

.method public substr([BII)[B
    .locals 1

    .line 819
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 820
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->substr([BII)V

    .line 821
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryBulkReply()[B

    move-result-object p1

    return-object p1
.end method

.method public varargs sunion([[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1457
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1458
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->sunion([[B)V

    .line 1459
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public varargs sunionstore([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1472
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1473
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->sunionstore([B[[B)V

    .line 1474
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public sync()V
    .locals 1

    .line 2952
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->sync()V

    return-void
.end method

.method public time()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 3316
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3317
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->time()V

    .line 3318
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getMultiBulkReply()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public ttl([B)Ljava/lang/Long;
    .locals 1

    .line 509
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 510
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->ttl([B)V

    .line 511
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public type([B)Ljava/lang/String;
    .locals 1

    .line 311
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 312
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->type([B)V

    .line 313
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public unwatch()Ljava/lang/String;
    .locals 1

    .line 1801
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->unwatch()V

    .line 1802
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public waitReplicas(IJ)Ljava/lang/Long;
    .locals 1

    .line 3334
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3335
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->waitReplicas(IJ)V

    .line 3336
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs watch([[B)Ljava/lang/String;
    .locals 1

    .line 1796
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->watch([[B)V

    .line 1797
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getStatusCodeReply()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BD[B)Ljava/lang/Long;
    .locals 1

    .line 1556
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1557
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zadd([BD[B)V

    .line 1558
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 6

    .line 1563
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1564
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zadd([BD[BLredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 1565
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BLjava/util/Map;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 1570
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1571
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zaddBinary([BLjava/util/Map;)V

    .line 1572
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zadd([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)Ljava/lang/Long;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Map<",
            "[B",
            "Ljava/lang/Double;",
            ">;",
            "Lredis/clients/jedis/params/sortedset/ZAddParams;",
            ")",
            "Ljava/lang/Long;"
        }
    .end annotation

    .line 1577
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1578
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zaddBinary([BLjava/util/Map;Lredis/clients/jedis/params/sortedset/ZAddParams;)V

    .line 1579
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcard([B)Ljava/lang/Long;
    .locals 1

    .line 1714
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1715
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1}, Lredis/clients/jedis/Client;->zcard([B)V

    .line 1716
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount([BDD)Ljava/lang/Long;
    .locals 0

    .line 2162
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->zcount([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zcount([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 2166
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2167
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zcount([B[B[B)V

    .line 2168
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zincrby([BD[B)Ljava/lang/Double;
    .locals 1

    .line 1625
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1626
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3, p4}, Lredis/clients/jedis/Client;->zincrby([BD[B)V

    .line 1627
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    .line 1628
    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)Ljava/lang/Double;
    .locals 6

    .line 1633
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1634
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-object v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zincrby([BD[BLredis/clients/jedis/params/sortedset/ZIncrByParams;)V

    .line 1635
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1640
    :cond_0
    invoke-static {p1}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore([BLredis/clients/jedis/ZParams;[[B)Ljava/lang/Long;
    .locals 1

    .line 2637
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2638
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zinterstore([BLredis/clients/jedis/ZParams;[[B)V

    .line 2639
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zinterstore([B[[B)Ljava/lang/Long;
    .locals 1

    .line 2601
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2602
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zinterstore([B[[B)V

    .line 2603
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zlexcount([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 2644
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2645
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zlexcount([B[B[B)V

    .line 2646
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrange([BJJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1584
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1585
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrange([BJJ)V

    .line 1586
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2651
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2652
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByLex([B[B[B)V

    .line 2653
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByLex([B[B[BII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2659
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2660
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByLex([B[B[BII)V

    .line 2661
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([BDD)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2219
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->zrangeByScore([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([BDDII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2277
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedis;->zrangeByScore([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2223
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2224
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[B)V

    .line 2225
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScore([B[B[BII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2282
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2283
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScore([B[B[BII)V

    .line 2284
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDD)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2335
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->zrangeByScoreWithScores([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([BDDII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2393
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedis;->zrangeByScoreWithScores([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2339
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2340
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[B)V

    .line 2341
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;->getBinaryTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeByScoreWithScores([B[B[BII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2398
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2399
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeByScoreWithScores([B[B[BII)V

    .line 2400
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;->getBinaryTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrangeWithScores([BJJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 1694
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1695
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrangeWithScores([BJJ)V

    .line 1696
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;->getBinaryTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrank([B[B)Ljava/lang/Long;
    .locals 1

    .line 1660
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1661
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrank([B[B)V

    .line 1662
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zrem([B[[B)Ljava/lang/Long;
    .locals 1

    .line 1601
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1602
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrem([B[[B)V

    .line 1603
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByLex([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 2680
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2681
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByLex([B[B[B)V

    .line 2682
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByRank([BJJ)Ljava/lang/Long;
    .locals 6

    .line 2472
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2473
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zremrangeByRank([BJJ)V

    .line 2474
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore([BDD)Ljava/lang/Long;
    .locals 0

    .line 2491
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->zremrangeByScore([B[B[B)Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zremrangeByScore([B[B[B)Ljava/lang/Long;
    .locals 1

    .line 2495
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2496
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zremrangeByScore([B[B[B)V

    .line 2497
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zrevrange([BJJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 1688
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1689
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrange([BJJ)V

    .line 1690
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2666
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2667
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByLex([B[B[B)V

    .line 2668
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByLex([B[B[BII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2673
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2674
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByLex([B[B[BII)V

    .line 2675
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([BDD)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2418
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->zrevrangeByScore([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([BDDII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2429
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedis;->zrevrangeByScore([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2422
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2423
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[B)V

    .line 2424
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScore([B[B[BII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "[B>;"
        }
    .end annotation

    .line 2434
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2435
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScore([B[B[BII)V

    .line 2436
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBinaryMultiBulkReply()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lredis/clients/jedis/BinaryJedis$SetFromList;->of(Ljava/util/List;)Lredis/clients/jedis/BinaryJedis$SetFromList;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDD)Ljava/util/Set;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDD)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2440
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object p3

    invoke-virtual {p0, p1, p2, p3}, Lredis/clients/jedis/BinaryJedis;->zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([BDDII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BDDII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2445
    invoke-static {p2, p3}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v2

    invoke-static {p4, p5}, Lredis/clients/jedis/Protocol;->toByteArray(D)[B

    move-result-object v3

    move-object v0, p0

    move-object v1, p1

    move v4, p6

    move v5, p7

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/BinaryJedis;->zrevrangeByScoreWithScores([B[B[BII)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([B[B[B)Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[B)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2449
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2450
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[B)V

    .line 2451
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;->getBinaryTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeByScoreWithScores([B[B[BII)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B[BII)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 2456
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2457
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeByScoreWithScores([B[B[BII)V

    .line 2458
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;->getBinaryTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrangeWithScores([BJJ)Ljava/util/Set;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJJ)",
            "Ljava/util/Set<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 1700
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1701
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lredis/clients/jedis/Client;->zrevrangeWithScores([BJJ)V

    .line 1702
    invoke-direct {p0}, Lredis/clients/jedis/BinaryJedis;->getBinaryTupledSet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public zrevrank([B[B)Ljava/lang/Long;
    .locals 1

    .line 1682
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1683
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zrevrank([B[B)V

    .line 1684
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public zscan([B[B)Lredis/clients/jedis/ScanResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B)",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 3418
    new-instance v0, Lredis/clients/jedis/ScanParams;

    invoke-direct {v0}, Lredis/clients/jedis/ScanParams;-><init>()V

    invoke-virtual {p0, p1, p2, v0}, Lredis/clients/jedis/BinaryJedis;->zscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;

    move-result-object p1

    return-object p1
.end method

.method public zscan([B[BLredis/clients/jedis/ScanParams;)Lredis/clients/jedis/ScanResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Lredis/clients/jedis/ScanParams;",
            ")",
            "Lredis/clients/jedis/ScanResult<",
            "Lredis/clients/jedis/Tuple;",
            ">;"
        }
    .end annotation

    .line 3423
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 3424
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zscan([B[BLredis/clients/jedis/ScanParams;)V

    .line 3425
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getObjectMultiBulkReply()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    .line 3426
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    check-cast p2, [B

    .line 3427
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    .line 3428
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 3429
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 3430
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3431
    new-instance v0, Lredis/clients/jedis/Tuple;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lredis/clients/util/SafeEncoder;->encode([B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lredis/clients/jedis/Tuple;-><init>([BLjava/lang/Double;)V

    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 3433
    :cond_0
    new-instance p1, Lredis/clients/jedis/ScanResult;

    invoke-direct {p1, p2, p3}, Lredis/clients/jedis/ScanResult;-><init>([BLjava/util/List;)V

    return-object p1
.end method

.method public zscore([B[B)Ljava/lang/Double;
    .locals 1

    .line 1730
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 1731
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zscore([B[B)V

    .line 1732
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getBulkReply()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 1733
    new-instance p2, Ljava/lang/Double;

    invoke-direct {p2, p1}, Ljava/lang/Double;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    return-object p2
.end method

.method public varargs zunionstore([BLredis/clients/jedis/ZParams;[[B)Ljava/lang/Long;
    .locals 1

    .line 2566
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2567
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2, p3}, Lredis/clients/jedis/Client;->zunionstore([BLredis/clients/jedis/ZParams;[[B)V

    .line 2568
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method

.method public varargs zunionstore([B[[B)Ljava/lang/Long;
    .locals 1

    .line 2530
    invoke-virtual {p0}, Lredis/clients/jedis/BinaryJedis;->checkIsInMultiOrPipeline()V

    .line 2531
    iget-object v0, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {v0, p1, p2}, Lredis/clients/jedis/Client;->zunionstore([B[[B)V

    .line 2532
    iget-object p1, p0, Lredis/clients/jedis/BinaryJedis;->client:Lredis/clients/jedis/Client;

    invoke-virtual {p1}, Lredis/clients/jedis/Client;->getIntegerReply()Ljava/lang/Long;

    move-result-object p1

    return-object p1
.end method
