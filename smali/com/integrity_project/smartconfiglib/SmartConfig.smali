.class public Lcom/integrity_project/smartconfiglib/SmartConfig;
.super Ljava/lang/Object;
.source "SmartConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;
    }
.end annotation


# static fields
.field private static final FIVE_MINUTE_TIMEOUT_MS:I = 0x493e0

.field private static final LOCAL_PORT:I = 0x3a98

.field private static final defaultNumberOfSetups:I = 0x4

.field private static final defaultNumberOfSyncs:I = 0xa

.field private static final defaultSyncHString:Ljava/lang/String; = "abcdefghijklmnopqrstuvw"

.field private static final defaultSyncLString:Ljava/lang/String; = "abc"

.field private static final defaultmDnsAckString:Ljava/lang/String; = "CC3000"

.field private static final mDnsListenPort:I = 0x14e9


# instance fields
.field ackWaitThread:Ljava/lang/Thread;

.field private encryptionKey:[B

.field private freeData:[B

.field private ftcData:Lcom/integrity_project/smartconfiglib/SmartConfigEncode;

.field private group:B

.field private ip:Ljava/lang/String;

.field private isListenSocketGracefullyClosed:Z

.field private key:Ljava/lang/String;

.field listenPort:I

.field private listenSocket:Ljava/net/MulticastSocket;

.field localPort:I

.field private mDnsAckString:Ljava/lang/String;

.field private m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

.field private nSetup:I

.field sendingThread:Ljava/lang/Thread;

.field sockAddr:Ljava/net/InetSocketAddress;

.field private ssid:Ljava/lang/String;

.field private stopSending:Z

.field private syncHString:Ljava/lang/String;

.field private syncLString:Ljava/lang/String;

.field private token:Ljava/lang/String;

.field waitForAckSocketTimeout:I


# direct methods
.method public constructor <init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v9, "CC3000"

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    .line 76
    invoke-direct/range {v0 .. v9}, Lcom/integrity_project/smartconfiglib/SmartConfig;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v10, 0x14e9

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    .line 90
    invoke-direct/range {v0 .. v10}, Lcom/integrity_project/smartconfiglib/SmartConfig;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;I)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v11, 0x3a98

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v10, p10

    .line 105
    invoke-direct/range {v0 .. v11}, Lcom/integrity_project/smartconfiglib/SmartConfig;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;II)V

    return-void
.end method

.method public constructor <init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;II)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const v12, 0x493e0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    .line 121
    invoke-direct/range {v0 .. v12}, Lcom/integrity_project/smartconfiglib/SmartConfig;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;III)V

    return-void
.end method

.method public constructor <init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;III)V
    .locals 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    const/4 v13, 0x4

    const/16 v14, 0xa

    const-string v15, "abc"

    const-string v16, "abcdefghijklmnopqrstuvw"

    .line 138
    invoke-direct/range {v0 .. v16}, Lcom/integrity_project/smartconfiglib/SmartConfig;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Lcom/integrity_project/smartconfiglib/SmartConfigListener;[BLjava/lang/String;[BLjava/lang/String;Ljava/lang/String;BLjava/lang/String;Ljava/lang/String;IIIIILjava/lang/String;Ljava/lang/String;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object v0, p0

    move-object v1, p2

    move-object v2, p4

    .line 159
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v3, 0x0

    .line 56
    iput-object v3, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

    move-object v4, p1

    .line 164
    iput-object v4, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

    .line 166
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->freeData:[B

    if-eqz v2, :cond_1

    .line 169
    array-length v4, v2

    if-eqz v4, :cond_1

    array-length v4, v2

    const/16 v5, 0x10

    if-ne v4, v5, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Encryption key must have 16 characters!"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 174
    :cond_1
    :goto_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x20

    if-gt v4, v5, :cond_5

    .line 178
    invoke-virtual {p6}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v4, v5, :cond_4

    .line 182
    invoke-virtual {p8}, Ljava/lang/String;->length()I

    move-result v4

    if-gt v4, v5, :cond_3

    move v4, p7

    .line 186
    iput-byte v4, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->group:B

    const/4 v4, 0x1

    .line 189
    iput-boolean v4, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->stopSending:Z

    const/4 v5, 0x0

    .line 191
    iput-boolean v5, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->isListenSocketGracefullyClosed:Z

    .line 193
    iput-object v3, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    .line 195
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->freeData:[B

    move-object v1, p5

    .line 197
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ip:Ljava/lang/String;

    move-object v1, p6

    .line 198
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ssid:Ljava/lang/String;

    move-object v1, p3

    .line 199
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->key:Ljava/lang/String;

    move-object v1, p8

    .line 200
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->token:Ljava/lang/String;

    move/from16 v1, p13

    .line 201
    iput v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->nSetup:I

    move-object/from16 v1, p15

    .line 204
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->syncLString:Ljava/lang/String;

    move-object/from16 v1, p16

    .line 205
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->syncHString:Ljava/lang/String;

    .line 207
    iput-object v2, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->encryptionKey:[B

    move-object/from16 v1, p9

    .line 211
    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->mDnsAckString:Ljava/lang/String;

    move/from16 v1, p10

    .line 213
    invoke-direct {p0, v1}, Lcom/integrity_project/smartconfiglib/SmartConfig;->createBroadcastUDPSocket(I)V

    move/from16 v1, p11

    .line 215
    iput v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->localPort:I

    const/16 v1, 0x14e9

    .line 216
    iput v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenPort:I

    move/from16 v1, p12

    .line 217
    iput v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->waitForAckSocketTimeout:I

    .line 219
    new-instance v1, Ljava/net/InetSocketAddress;

    iget-object v2, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ip:Ljava/lang/String;

    iget v3, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->localPort:I

    invoke-direct {v1, v2, v3}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    iput-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sockAddr:Ljava/net/InetSocketAddress;

    .line 233
    iget-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->key:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    new-array v1, v1, [B

    .line 234
    iget-object v1, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->key:Ljava/lang/String;

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 235
    iget-object v2, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->encryptionKey:[B

    if-eqz v2, :cond_2

    .line 236
    invoke-direct {p0, v1}, Lcom/integrity_project/smartconfiglib/SmartConfig;->encryptData([B)[B

    move-result-object v1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 240
    :goto_1
    new-instance v2, Lcom/integrity_project/smartconfiglib/SmartConfigEncode;

    iget-object v3, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ssid:Ljava/lang/String;

    iget-object v5, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->freeData:[B

    iget-object v6, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->token:Ljava/lang/String;

    move-object p1, v2

    move-object p2, v3

    move-object p3, v1

    move-object p4, v5

    move-object p5, v6

    move p6, v4

    invoke-direct/range {p1 .. p6}, Lcom/integrity_project/smartconfiglib/SmartConfigEncode;-><init>(Ljava/lang/String;[B[BLjava/lang/String;Z)V

    iput-object v2, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ftcData:Lcom/integrity_project/smartconfiglib/SmartConfigEncode;

    return-void

    .line 183
    :cond_3
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Token is too long! Maximum length is 32 characters."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 179
    :cond_4
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Network name (SSID) is too long! Maximum length is 32 characters."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 175
    :cond_5
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "Password is too long! Maximum length is 32 characters."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method static synthetic access$0(Lcom/integrity_project/smartconfiglib/SmartConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 278
    invoke-direct {p0}, Lcom/integrity_project/smartconfiglib/SmartConfig;->send()V

    return-void
.end method

.method static synthetic access$1(Lcom/integrity_project/smartconfiglib/SmartConfig;)Lcom/integrity_project/smartconfiglib/SmartConfigListener;
    .locals 0

    .line 56
    iget-object p0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

    return-object p0
.end method

.method static synthetic access$2(Lcom/integrity_project/smartconfiglib/SmartConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 418
    invoke-direct {p0}, Lcom/integrity_project/smartconfiglib/SmartConfig;->waitForAck()V

    return-void
.end method

.method private createBroadcastUDPSocket(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 252
    new-instance v0, Ljava/net/InetSocketAddress;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 255
    new-instance p1, Ljava/net/MulticastSocket;

    invoke-direct {p1, v1}, Ljava/net/MulticastSocket;-><init>(Ljava/net/SocketAddress;)V

    iput-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    .line 258
    iget-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljava/net/MulticastSocket;->setReuseAddress(Z)V

    .line 261
    iget-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    invoke-virtual {p1, v0}, Ljava/net/MulticastSocket;->bind(Ljava/net/SocketAddress;)V

    .line 264
    iget-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Ljava/net/MulticastSocket;->setTimeToLive(I)V

    .line 267
    iget-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    const-string v0, "224.0.0.251"

    invoke-static {v0}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/net/MulticastSocket;->joinGroup(Ljava/net/InetAddress;)V

    .line 270
    iget-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    invoke-virtual {p1, v1}, Ljava/net/MulticastSocket;->setBroadcast(Z)V

    return-void
.end method

.method private encryptData([B)[B
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0x10

    new-array v3, v2, [B

    const/4 v4, 0x1

    const/4 v5, 0x0

    aput-byte v4, v3, v5

    const/4 v6, 0x3

    aput-byte v6, v3, v4

    const/16 v7, 0x19

    const/4 v8, 0x2

    aput-byte v7, v3, v8

    const/16 v9, -0x2e

    aput-byte v9, v3, v6

    const/16 v10, -0x4f

    const/4 v11, 0x4

    aput-byte v10, v3, v11

    const/16 v12, 0x51

    const/4 v13, 0x5

    aput-byte v12, v3, v13

    const/16 v14, -0xe

    const/4 v15, 0x6

    aput-byte v14, v3, v15

    const/16 v16, 0x9

    const/16 v17, 0x7

    aput-byte v16, v3, v17

    const/16 v17, 0x8

    const/16 v18, 0x70

    aput-byte v18, v3, v17

    const/16 v17, 0x61

    aput-byte v17, v3, v16

    const/16 v17, 0xa

    const/16 v18, -0x3d

    aput-byte v18, v3, v17

    const/16 v17, 0xb

    const/16 v18, -0x35

    aput-byte v18, v3, v17

    const/16 v17, 0xc

    const/16 v18, 0x30

    aput-byte v18, v3, v17

    const/16 v17, 0xd

    const/16 v18, 0x7d

    aput-byte v18, v3, v17

    const/16 v17, 0xf

    aput-byte v4, v3, v17

    new-array v14, v2, [B

    aput-byte v4, v14, v5

    aput-byte v6, v14, v4

    aput-byte v7, v14, v8

    aput-byte v9, v14, v6

    aput-byte v10, v14, v11

    aput-byte v12, v14, v13

    const/16 v6, -0xe

    aput-byte v6, v14, v15

    const/4 v6, 0x7

    aput-byte v16, v14, v6

    const/16 v6, 0x8

    const/16 v7, 0x70

    aput-byte v7, v14, v6

    const/16 v6, 0x61

    aput-byte v6, v14, v16

    const/16 v6, 0xa

    const/16 v7, -0x3d

    aput-byte v7, v14, v6

    const/16 v6, 0xb

    const/16 v7, -0x35

    aput-byte v7, v14, v6

    const/16 v6, 0xc

    const/16 v7, 0x30

    aput-byte v7, v14, v6

    const/16 v6, 0xd

    const/16 v7, 0x7d

    aput-byte v7, v14, v6

    const/16 v6, 0xf

    aput-byte v8, v14, v6

    .line 517
    iget-object v6, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->encryptionKey:[B

    if-eqz v6, :cond_6

    array-length v6, v6

    if-nez v6, :cond_0

    goto/16 :goto_5

    :cond_0
    const/16 v6, 0x20

    new-array v7, v6, [B

    new-array v8, v2, [B

    new-array v9, v2, [B

    new-array v10, v2, [B

    const/4 v11, 0x0

    :goto_0
    if-lt v11, v2, :cond_4

    .line 543
    iget-object v11, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->encryptionKey:[B

    invoke-static {v11, v5, v10, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 547
    array-length v11, v1

    if-ge v11, v6, :cond_1

    .line 549
    array-length v11, v1

    int-to-byte v11, v11

    aput-byte v11, v7, v5

    const/4 v11, 0x1

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    .line 554
    :goto_1
    array-length v12, v1

    invoke-static {v1, v5, v7, v11, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 555
    array-length v1, v1

    add-int/2addr v11, v1

    :goto_2
    if-lt v11, v6, :cond_3

    const/4 v1, 0x0

    :goto_3
    if-lt v1, v2, :cond_2

    const-string v1, "AES/OFB/NoPadding"

    .line 569
    invoke-static {v1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v1

    .line 571
    new-instance v7, Ljavax/crypto/spec/SecretKeySpec;

    const-string v11, "AES"

    invoke-direct {v7, v10, v11}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-array v6, v6, [B

    .line 575
    new-instance v10, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v10, v3}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 576
    new-instance v3, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v3, v14}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 578
    invoke-virtual {v1, v4, v7, v10}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 579
    invoke-virtual {v1, v8}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v8

    .line 581
    invoke-virtual {v1, v4, v7, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 582
    invoke-virtual {v1, v9}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object v1

    .line 584
    invoke-static {v8, v5, v6, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 585
    invoke-static {v1, v5, v6, v2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v6

    .line 565
    :cond_2
    aget-byte v11, v7, v1

    aput-byte v11, v8, v1

    add-int/lit8 v11, v1, 0x10

    .line 566
    aget-byte v11, v7, v11

    aput-byte v11, v9, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 560
    :cond_3
    aput-byte v5, v7, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    .line 534
    :cond_4
    iget-object v12, v0, Lcom/integrity_project/smartconfiglib/SmartConfig;->encryptionKey:[B

    array-length v13, v12

    if-ge v11, v13, :cond_5

    .line 535
    aget-byte v12, v12, v11

    aput-byte v12, v10, v11

    goto :goto_4

    .line 538
    :cond_5
    aput-byte v5, v10, v11

    :goto_4
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_6
    :goto_5
    return-object v1
.end method

.method private makePaddedByteArray(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 594
    new-array v0, p1, [B

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-lt v2, p1, :cond_0

    return-object v0

    :cond_0
    const-string v3, "1"

    .line 597
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0
.end method

.method private parseMDns([B)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 470
    array-length v0, p1

    const/4 v1, 0x0

    const/16 v2, 0xd

    if-ge v0, v2, :cond_0

    return v1

    :cond_0
    const/16 v0, 0xc

    .line 472
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    :goto_0
    if-gtz v0, :cond_3

    add-int/lit8 v2, v2, 0xa

    .line 494
    array-length v0, p1

    add-int/lit8 v3, v2, 0x1

    if-ge v0, v3, :cond_1

    return v1

    .line 496
    :cond_1
    aget-byte v0, p1, v2

    and-int/lit16 v0, v0, 0xff

    .line 500
    array-length v2, p1

    add-int v4, v3, v0

    if-ge v2, v4, :cond_2

    return v1

    .line 502
    :cond_2
    new-instance v1, Ljava/lang/String;

    invoke-direct {v1, p1, v3, v0}, Ljava/lang/String;-><init>([BII)V

    .line 505
    iget-object p1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->mDnsAckString:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 478
    :cond_3
    array-length v3, p1

    add-int/2addr v2, v0

    if-ge v3, v2, :cond_4

    return v1

    .line 484
    :cond_4
    array-length v0, p1

    add-int/lit8 v3, v2, 0x1

    if-ge v0, v3, :cond_5

    return v1

    .line 486
    :cond_5
    aget-byte v0, p1, v2

    and-int/lit16 v0, v0, 0xff

    move v2, v3

    goto :goto_0
.end method

.method private send()V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ftcData:Lcom/integrity_project/smartconfiglib/SmartConfigEncode;

    invoke-virtual {v0}, Lcom/integrity_project/smartconfiglib/SmartConfigEncode;->getmData()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 281
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/16 v1, 0x640

    new-array v1, v1, [B

    .line 283
    iget-object v2, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->syncLString:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    .line 284
    iget-object v3, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->syncHString:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    .line 286
    array-length v1, v1

    invoke-direct {p0, v1}, Lcom/integrity_project/smartconfiglib/SmartConfig;->makePaddedByteArray(I)[B

    move-result-object v1

    .line 289
    iget-object v4, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ftcData:Lcom/integrity_project/smartconfiglib/SmartConfigEncode;

    invoke-virtual {v4}, Lcom/integrity_project/smartconfiglib/SmartConfigEncode;->getmData()Ljava/util/ArrayList;

    move-result-object v4

    .line 291
    :goto_0
    iget-boolean v5, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->stopSending:Z

    if-eqz v5, :cond_0

    return-void

    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 295
    :goto_1
    iget v7, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->nSetup:I

    if-lt v6, v7, :cond_1

    const-wide/16 v5, 0x64

    .line 318
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_1
    const/4 v7, 0x0

    :goto_2
    if-lt v7, v0, :cond_2

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 297
    :cond_2
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    .line 311
    rem-int/lit8 v9, v6, 0x2

    if-nez v9, :cond_3

    new-instance v9, Ljava/net/DatagramPacket;

    array-length v10, v2

    iget-object v11, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sockAddr:Ljava/net/InetSocketAddress;

    invoke-direct {v9, v2, v10, v11}, Ljava/net/DatagramPacket;-><init>([BILjava/net/SocketAddress;)V

    iget v10, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->localPort:I

    invoke-direct {p0, v9, v10}, Lcom/integrity_project/smartconfiglib/SmartConfig;->sendData(Ljava/net/DatagramPacket;I)V

    goto :goto_3

    .line 312
    :cond_3
    new-instance v9, Ljava/net/DatagramPacket;

    array-length v10, v3

    iget-byte v11, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->group:B

    sub-int/2addr v10, v11

    iget-object v11, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sockAddr:Ljava/net/InetSocketAddress;

    invoke-direct {v9, v3, v10, v11}, Ljava/net/DatagramPacket;-><init>([BILjava/net/SocketAddress;)V

    iget v10, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->localPort:I

    invoke-direct {p0, v9, v10}, Lcom/integrity_project/smartconfiglib/SmartConfig;->sendData(Ljava/net/DatagramPacket;I)V

    .line 314
    :goto_3
    new-instance v9, Ljava/net/DatagramPacket;

    iget-object v10, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sockAddr:Ljava/net/InetSocketAddress;

    invoke-direct {v9, v1, v8, v10}, Ljava/net/DatagramPacket;-><init>([BILjava/net/SocketAddress;)V

    iget v8, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->localPort:I

    invoke-direct {p0, v9, v8}, Lcom/integrity_project/smartconfiglib/SmartConfig;->sendData(Ljava/net/DatagramPacket;I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_2
.end method

.method private sendData(Ljava/net/DatagramPacket;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 327
    new-instance v0, Ljava/net/DatagramSocket;

    invoke-direct {v0, p2}, Ljava/net/DatagramSocket;-><init>(I)V

    .line 329
    invoke-virtual {v0, p1}, Ljava/net/DatagramSocket;->send(Ljava/net/DatagramPacket;)V

    .line 331
    invoke-virtual {v0}, Ljava/net/DatagramSocket;->close()V

    return-void
.end method

.method private waitForAck()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/16 v0, 0x4000

    new-array v1, v0, [B

    .line 423
    new-instance v2, Ljava/net/DatagramPacket;

    invoke-direct {v2, v1, v0}, Ljava/net/DatagramPacket;-><init>([BI)V

    .line 424
    iget v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->waitForAckSocketTimeout:I

    .line 426
    :cond_0
    iget-boolean v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->stopSending:Z

    if-eqz v1, :cond_1

    goto :goto_0

    .line 428
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 429
    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    invoke-virtual {v1, v0}, Ljava/net/MulticastSocket;->setSoTimeout(I)V

    .line 431
    :try_start_0
    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    invoke-virtual {v1, v2}, Ljava/net/MulticastSocket;->receive(Ljava/net/DatagramPacket;)V
    :try_end_0
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 443
    invoke-virtual {v2}, Ljava/net/DatagramPacket;->getData()[B

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/integrity_project/smartconfiglib/SmartConfig;->parseMDns([B)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 444
    invoke-virtual {p0}, Lcom/integrity_project/smartconfiglib/SmartConfig;->stopTransmitting()V

    .line 445
    new-instance v0, Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;

    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

    sget-object v2, Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;->FTC_SUCCESS:Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;

    invoke-direct {v0, p0, v1, v2}, Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfig;Lcom/integrity_project/smartconfiglib/SmartConfigListener;Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;)V

    goto :goto_0

    :cond_2
    int-to-long v0, v0

    .line 448
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    const-wide/32 v3, 0xf4240

    div-long/2addr v5, v3

    sub-long/2addr v0, v5

    long-to-int v0, v0

    if-gtz v0, :cond_0

    .line 451
    new-instance v0, Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;

    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

    sget-object v2, Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;->FTC_TIMEOUT:Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;

    invoke-direct {v0, p0, v1, v2}, Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfig;Lcom/integrity_project/smartconfiglib/SmartConfigListener;Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 438
    iget-boolean v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->isListenSocketGracefullyClosed:Z

    if-eqz v1, :cond_3

    goto :goto_0

    .line 440
    :cond_3
    throw v0

    :catch_1
    nop

    .line 433
    iget-boolean v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->isListenSocketGracefullyClosed:Z

    if-eqz v0, :cond_4

    goto :goto_0

    .line 435
    :cond_4
    new-instance v0, Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;

    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->m_listener:Lcom/integrity_project/smartconfiglib/SmartConfigListener;

    sget-object v2, Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;->FTC_TIMEOUT:Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;

    invoke-direct {v0, p0, v1, v2}, Lcom/integrity_project/smartconfiglib/SmartConfig$NotifyThread;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfig;Lcom/integrity_project/smartconfiglib/SmartConfigListener;Lcom/integrity_project/smartconfiglib/SmartConfigListener$SmtCfgEvent;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public stopTransmitting()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x1

    .line 403
    iput-boolean v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->isListenSocketGracefullyClosed:Z

    .line 404
    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->listenSocket:Ljava/net/MulticastSocket;

    invoke-virtual {v1}, Ljava/net/MulticastSocket;->close()V

    .line 406
    iput-boolean v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->stopSending:Z

    .line 407
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sendingThread:Ljava/lang/Thread;

    if-eq v0, v1, :cond_0

    .line 408
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V

    .line 409
    :cond_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ackWaitThread:Ljava/lang/Thread;

    if-eq v0, v1, :cond_1

    .line 410
    invoke-virtual {v1}, Ljava/lang/Thread;->join()V

    :cond_1
    return-void
.end method

.method public transmitSettings()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    .line 370
    iput-boolean v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->stopSending:Z

    .line 371
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/integrity_project/smartconfiglib/SmartConfig$1;

    invoke-direct {v1, p0}, Lcom/integrity_project/smartconfiglib/SmartConfig$1;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfig;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sendingThread:Ljava/lang/Thread;

    .line 381
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->sendingThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 383
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/integrity_project/smartconfiglib/SmartConfig$2;

    invoke-direct {v1, p0}, Lcom/integrity_project/smartconfiglib/SmartConfig$2;-><init>(Lcom/integrity_project/smartconfiglib/SmartConfig;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ackWaitThread:Ljava/lang/Thread;

    .line 393
    iget-object v0, p0, Lcom/integrity_project/smartconfiglib/SmartConfig;->ackWaitThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method
