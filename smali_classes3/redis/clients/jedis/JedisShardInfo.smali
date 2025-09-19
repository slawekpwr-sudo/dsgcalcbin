.class public Lredis/clients/jedis/JedisShardInfo;
.super Lredis/clients/util/ShardInfo;
.source "JedisShardInfo.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lredis/clients/util/ShardInfo<",
        "Lredis/clients/jedis/Jedis;",
        ">;"
    }
.end annotation


# instance fields
.field private connectionTimeout:I

.field private db:I

.field private host:Ljava/lang/String;

.field private hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

.field private name:Ljava/lang/String;

.field private password:Ljava/lang/String;

.field private port:I

.field private soTimeout:I

.field private ssl:Z

.field private sslParameters:Ljavax/net/ssl/SSLParameters;

.field private sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    .line 30
    invoke-direct {p0, v0}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 31
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    .line 32
    invoke-static {v0}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 33
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 34
    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result p1

    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 35
    invoke-static {v0}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 36
    invoke-static {v0}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result p1

    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 37
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string v0, "rediss"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    goto :goto_0

    .line 39
    :cond_0
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    const/16 p1, 0x18eb

    .line 40
    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    :goto_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    const/16 v0, 0x7d0

    .line 68
    invoke-direct {p0, p1, p2, v0}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;II)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p3

    .line 96
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIII)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIII)V
    .locals 0

    .line 133
    invoke-direct {p0, p5}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 p5, 0x0

    .line 20
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 p5, 0x0

    .line 23
    iput p5, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 134
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 135
    iput p2, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 136
    iput p3, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    .line 137
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIZ)V
    .locals 0

    .line 142
    invoke-direct {p0, p5}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 p5, 0x0

    .line 20
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 p5, 0x0

    .line 23
    iput p5, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 143
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 144
    iput p2, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 145
    iput p3, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    .line 146
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    .line 147
    iput-boolean p6, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 153
    invoke-direct {p0, p5}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 p5, 0x0

    .line 20
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 p5, 0x0

    .line 23
    iput p5, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 154
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 155
    iput p2, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 156
    iput p3, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    .line 157
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    .line 158
    iput-boolean p6, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    .line 159
    iput-object p7, p0, Lredis/clients/jedis/JedisShardInfo;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 160
    iput-object p8, p0, Lredis/clients/jedis/JedisShardInfo;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 161
    iput-object p9, p0, Lredis/clients/jedis/JedisShardInfo;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p3

    .line 111
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIII)V

    .line 112
    iput-object p4, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;Z)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p3

    .line 116
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIII)V

    .line 117
    iput-object p4, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    .line 118
    iput-boolean p5, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 6

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p3

    .line 124
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIII)V

    .line 125
    iput-object p4, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    .line 126
    iput-boolean p5, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    .line 127
    iput-object p6, p0, Lredis/clients/jedis/JedisShardInfo;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 128
    iput-object p7, p0, Lredis/clients/jedis/JedisShardInfo;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 129
    iput-object p8, p0, Lredis/clients/jedis/JedisShardInfo;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZ)V
    .locals 7

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p3

    move v6, p4

    .line 100
    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIIIZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 10

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p3

    move v6, p4

    move-object v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    .line 106
    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 1

    const/16 v0, 0x7d0

    .line 82
    invoke-direct {p0, p1, p2, v0, p3}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 6

    const/16 v3, 0x7d0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move v5, p4

    .line 86
    invoke-direct/range {v0 .. v5}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IILjava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 9

    const/16 v3, 0x7d0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    .line 91
    invoke-direct/range {v0 .. v8}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IILjava/lang/String;ZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZ)V
    .locals 7

    const/16 v3, 0x7d0

    const/16 v4, 0x7d0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v6, p3

    .line 72
    invoke-direct/range {v0 .. v6}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIIIZ)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;IZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 10

    const/16 v3, 0x7d0

    const/16 v4, 0x7d0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v6, p3

    move-object v7, p4

    move-object v8, p5

    move-object/from16 v9, p6

    .line 77
    invoke-direct/range {v0 .. v9}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;IIIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x18eb

    .line 64
    invoke-direct {p0, p1, v0, p2}, Lredis/clients/jedis/JedisShardInfo;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;III)V
    .locals 0

    .line 165
    invoke-direct {p0, p5}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 p5, 0x0

    .line 20
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 p5, 0x0

    .line 23
    iput p5, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 166
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 167
    iput-object p2, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    .line 168
    iput p3, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 169
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    .line 170
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIZ)V
    .locals 0

    .line 175
    invoke-direct {p0, p5}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 p5, 0x0

    .line 20
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 p5, 0x0

    .line 23
    iput p5, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 176
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 177
    iput-object p2, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    .line 178
    iput p3, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 179
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    .line 180
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    .line 181
    iput-boolean p6, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIIZLjavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 0

    .line 187
    invoke-direct {p0, p5}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 p5, 0x0

    .line 20
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object p5, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 p5, 0x0

    .line 23
    iput p5, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 188
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 189
    iput-object p2, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    .line 190
    iput p3, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 191
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    .line 192
    iput p4, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    .line 193
    iput-boolean p6, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    .line 194
    iput-object p7, p0, Lredis/clients/jedis/JedisShardInfo;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 195
    iput-object p8, p0, Lredis/clients/jedis/JedisShardInfo;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 196
    iput-object p9, p0, Lredis/clients/jedis/JedisShardInfo;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 2

    const/4 v0, 0x1

    .line 46
    invoke-direct {p0, v0}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 v0, 0x0

    .line 20
    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 v0, 0x0

    .line 23
    iput v0, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 47
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object v0

    .line 48
    invoke-static {v0}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 49
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 50
    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    move-result p1

    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 51
    invoke-static {v0}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 52
    invoke-static {v0}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result p1

    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 53
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string v0, "rediss"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    .line 54
    iput-object p2, p0, Lredis/clients/jedis/JedisShardInfo;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 55
    iput-object p3, p0, Lredis/clients/jedis/JedisShardInfo;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 56
    iput-object p4, p0, Lredis/clients/jedis/JedisShardInfo;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    goto :goto_0

    .line 58
    :cond_0
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    const/16 p1, 0x18eb

    .line 59
    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    :goto_0
    return-void
.end method

.method public constructor <init>(Ljava/net/URI;)V
    .locals 3

    const/4 v0, 0x1

    .line 200
    invoke-direct {p0, v0}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 v1, 0x0

    .line 20
    iput-object v1, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object v1, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 v1, 0x0

    .line 23
    iput v1, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 201
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 206
    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 207
    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v0

    iput v0, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 208
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 209
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result v0

    iput v0, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 210
    invoke-virtual {p1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string v0, "rediss"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    return-void

    .line 202
    :cond_0
    new-instance v2, Lredis/clients/jedis/exceptions/InvalidURIException;

    new-array v0, v0, [Ljava/lang/Object;

    .line 203
    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const-string p1, "Cannot open Redis connection due invalid URI. %s"

    .line 202
    invoke-static {p1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lredis/clients/jedis/exceptions/InvalidURIException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method public constructor <init>(Ljava/net/URI;Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/SSLParameters;Ljavax/net/ssl/HostnameVerifier;)V
    .locals 3

    const/4 v0, 0x1

    .line 215
    invoke-direct {p0, v0}, Lredis/clients/util/ShardInfo;-><init>(I)V

    const/4 v1, 0x0

    .line 20
    iput-object v1, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 21
    iput-object v1, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    const/4 v1, 0x0

    .line 23
    iput v1, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 216
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->isValid(Ljava/net/URI;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 221
    invoke-virtual {p1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    .line 222
    invoke-virtual {p1}, Ljava/net/URI;->getPort()I

    move-result v0

    iput v0, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    .line 223
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getPassword(Ljava/net/URI;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    .line 224
    invoke-static {p1}, Lredis/clients/util/JedisURIHelper;->getDBIndex(Ljava/net/URI;)I

    move-result v0

    iput v0, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    .line 225
    invoke-virtual {p1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object p1

    const-string v0, "rediss"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    .line 226
    iput-object p2, p0, Lredis/clients/jedis/JedisShardInfo;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    .line 227
    iput-object p3, p0, Lredis/clients/jedis/JedisShardInfo;->sslParameters:Ljavax/net/ssl/SSLParameters;

    .line 228
    iput-object p4, p0, Lredis/clients/jedis/JedisShardInfo;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-void

    .line 217
    :cond_0
    new-instance p2, Lredis/clients/jedis/exceptions/InvalidURIException;

    new-array p3, v0, [Ljava/lang/Object;

    .line 218
    invoke-virtual {p1}, Ljava/net/URI;->toString()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p3, v1

    const-string p1, "Cannot open Redis connection due invalid URI. %s"

    .line 217
    invoke-static {p1, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Lredis/clients/jedis/exceptions/InvalidURIException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public bridge synthetic createResource()Ljava/lang/Object;
    .locals 1

    .line 14
    invoke-virtual {p0}, Lredis/clients/jedis/JedisShardInfo;->createResource()Lredis/clients/jedis/Jedis;

    move-result-object v0

    return-object v0
.end method

.method public createResource()Lredis/clients/jedis/Jedis;
    .locals 1

    .line 293
    new-instance v0, Lredis/clients/jedis/Jedis;

    invoke-direct {v0, p0}, Lredis/clients/jedis/Jedis;-><init>(Lredis/clients/jedis/JedisShardInfo;)V

    return-object v0
.end method

.method public getConnectionTimeout()I
    .locals 1

    .line 252
    iget v0, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    return v0
.end method

.method public getDb()I
    .locals 1

    .line 272
    iget v0, p0, Lredis/clients/jedis/JedisShardInfo;->db:I

    return v0
.end method

.method public getHost()Ljava/lang/String;
    .locals 1

    .line 236
    iget-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    return-object v0
.end method

.method public getHostnameVerifier()Ljavax/net/ssl/HostnameVerifier;
    .locals 1

    .line 288
    iget-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->hostnameVerifier:Ljavax/net/ssl/HostnameVerifier;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 268
    iget-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 244
    iget-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getPort()I
    .locals 1

    .line 240
    iget v0, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    return v0
.end method

.method public getSoTimeout()I
    .locals 1

    .line 260
    iget v0, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    return v0
.end method

.method public getSsl()Z
    .locals 1

    .line 276
    iget-boolean v0, p0, Lredis/clients/jedis/JedisShardInfo;->ssl:Z

    return v0
.end method

.method public getSslParameters()Ljavax/net/ssl/SSLParameters;
    .locals 1

    .line 284
    iget-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->sslParameters:Ljavax/net/ssl/SSLParameters;

    return-object v0
.end method

.method public getSslSocketFactory()Ljavax/net/ssl/SSLSocketFactory;
    .locals 1

    .line 280
    iget-object v0, p0, Lredis/clients/jedis/JedisShardInfo;->sslSocketFactory:Ljavax/net/ssl/SSLSocketFactory;

    return-object v0
.end method

.method public setConnectionTimeout(I)V
    .locals 0

    .line 256
    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->connectionTimeout:I

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lredis/clients/jedis/JedisShardInfo;->password:Ljava/lang/String;

    return-void
.end method

.method public setSoTimeout(I)V
    .locals 0

    .line 264
    iput p1, p0, Lredis/clients/jedis/JedisShardInfo;->soTimeout:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lredis/clients/jedis/JedisShardInfo;->host:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lredis/clients/jedis/JedisShardInfo;->port:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lredis/clients/jedis/JedisShardInfo;->getWeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
