.class public Lio/rong/push/core/PushProtocalStack$ConnectMessage;
.super Lio/rong/push/core/PushProtocalStack$Message;
.source "PushProtocalStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushProtocalStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConnectMessage"
.end annotation


# static fields
.field private static CONNECT_HEADER_SIZE:I = 0xc


# instance fields
.field private cleanSession:Z

.field private clientId:Ljava/lang/String;

.field private hasPassword:Z

.field private hasUsername:Z

.field private hasWill:Z

.field private keepAlive:I

.field private password:Ljava/lang/String;

.field private protocolId:Ljava/lang/String;

.field private protocolVersion:B

.field private retainWill:Z

.field private username:Ljava/lang/String;

.field private will:Ljava/lang/String;

.field private willQoS:Lio/rong/push/core/PushProtocalStack$QoS;

.field private willTopic:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 191
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-direct {p0, v0}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Type;)V

    const-string v0, "MQIsdp"

    .line 175
    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolId:Ljava/lang/String;

    const/4 v0, 0x3

    .line 176
    iput-byte v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolVersion:B

    return-void
.end method

.method public constructor <init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    invoke-direct {p0, p1}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    const-string p1, "MQIsdp"

    .line 175
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolId:Ljava/lang/String;

    const/4 p1, 0x3

    .line 176
    iput-byte p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolVersion:B

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZI)V
    .locals 2

    .line 199
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNECT:Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-direct {p0, v0}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Type;)V

    const-string v0, "MQIsdp"

    .line 175
    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolId:Ljava/lang/String;

    const/4 v0, 0x3

    .line 176
    iput-byte v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolVersion:B

    if-eqz p1, :cond_0

    .line 200
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-gt v0, v1, :cond_0

    .line 203
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->clientId:Ljava/lang/String;

    .line 204
    iput-boolean p2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->cleanSession:Z

    .line 205
    iput p3, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->keepAlive:I

    return-void

    .line 201
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Client id cannot be null and must be at most 64 characters long: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method


# virtual methods
.method public getClientId()Ljava/lang/String;
    .locals 1

    .line 339
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->clientId:Ljava/lang/String;

    return-object v0
.end method

.method public getKeepAlive()I
    .locals 1

    .line 343
    iget v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->keepAlive:I

    return v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 351
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getProtocolId()Ljava/lang/String;
    .locals 1

    .line 331
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolId:Ljava/lang/String;

    return-object v0
.end method

.method public getProtocolVersion()B
    .locals 1

    .line 335
    iget-byte v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolVersion:B

    return v0
.end method

.method public getUsername()Ljava/lang/String;
    .locals 1

    .line 347
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->username:Ljava/lang/String;

    return-object v0
.end method

.method public getWill()Ljava/lang/String;
    .locals 1

    .line 363
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->will:Ljava/lang/String;

    return-object v0
.end method

.method public getWillQoS()Lio/rong/push/core/PushProtocalStack$QoS;
    .locals 1

    .line 367
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willQoS:Lio/rong/push/core/PushProtocalStack$QoS;

    return-object v0
.end method

.method public getWillTopic()Ljava/lang/String;
    .locals 1

    .line 359
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willTopic:Ljava/lang/String;

    return-object v0
.end method

.method public hasPassword()Z
    .locals 1

    .line 379
    iget-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasPassword:Z

    return v0
.end method

.method public hasUsername()Z
    .locals 1

    .line 375
    iget-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasUsername:Z

    return v0
.end method

.method public hasWill()Z
    .locals 1

    .line 383
    iget-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasWill:Z

    return v0
.end method

.method public isCleanSession()Z
    .locals 1

    .line 355
    iget-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->cleanSession:Z

    return v0
.end method

.method public isWillRetained()Z
    .locals 1

    .line 371
    iget-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->retainWill:Z

    return v0
.end method

.method protected messageLength()I
    .locals 2

    .line 210
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->clientId:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v0

    array-length v0, v0

    .line 211
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willTopic:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1

    add-int/2addr v0, v1

    .line 212
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->will:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1

    add-int/2addr v0, v1

    .line 213
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->username:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1

    add-int/2addr v0, v1

    .line 214
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->password:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1

    add-int/2addr v0, v1

    .line 215
    sget v1, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->CONNECT_HEADER_SIZE:I

    add-int/2addr v0, v1

    return v0
.end method

.method protected readMessage(Ljava/io/InputStream;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    new-instance p2, Ljava/io/DataInputStream;

    invoke-direct {p2, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 221
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolId:Ljava/lang/String;

    .line 222
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readByte()B

    move-result p1

    iput-byte p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolVersion:B

    .line 223
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readByte()B

    move-result p1

    and-int/lit16 v0, p1, 0x80

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 224
    :goto_0
    iput-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasUsername:Z

    and-int/lit8 v0, p1, 0x40

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 225
    :goto_1
    iput-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasPassword:Z

    and-int/lit8 v0, p1, 0x20

    if-lez v0, :cond_2

    const/4 v3, 0x1

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    .line 226
    :goto_2
    iput-boolean v3, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->retainWill:Z

    shr-int/lit8 v3, p1, 0x3

    and-int/lit8 v3, v3, 0x3

    .line 227
    invoke-static {v3}, Lio/rong/push/core/PushProtocalStack$QoS;->valueOf(I)Lio/rong/push/core/PushProtocalStack$QoS;

    move-result-object v3

    iput-object v3, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willQoS:Lio/rong/push/core/PushProtocalStack$QoS;

    and-int/lit8 p1, p1, 0x4

    if-lez p1, :cond_3

    const/4 p1, 0x1

    goto :goto_3

    :cond_3
    const/4 p1, 0x0

    .line 228
    :goto_3
    iput-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasWill:Z

    if-lez v0, :cond_4

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    .line 229
    :goto_4
    iput-boolean v1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->cleanSession:Z

    .line 230
    invoke-virtual {p2}, Ljava/io/DataInputStream;->read()I

    move-result p1

    mul-int/lit16 p1, p1, 0x100

    invoke-virtual {p2}, Ljava/io/DataInputStream;->read()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->keepAlive:I

    .line 231
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->clientId:Ljava/lang/String;

    .line 232
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasWill:Z

    if-eqz p1, :cond_5

    .line 233
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willTopic:Ljava/lang/String;

    .line 234
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->will:Ljava/lang/String;

    .line 236
    :cond_5
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasUsername:Z

    if-eqz p1, :cond_6

    .line 238
    :try_start_0
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->username:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/EOFException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    nop

    .line 243
    :cond_6
    :goto_5
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasPassword:Z

    if-eqz p1, :cond_7

    .line 245
    :try_start_1
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->password:Ljava/lang/String;
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_7
    return-void
.end method

.method public setCredentials(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 283
    invoke-virtual {p0, p1, v0}, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->setCredentials(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public setCredentials(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 288
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 289
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "It is not valid to supply a password without supplying a username."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 292
    :cond_2
    :goto_0
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->username:Ljava/lang/String;

    .line 293
    iput-object p2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->password:Ljava/lang/String;

    .line 294
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->username:Ljava/lang/String;

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasUsername:Z

    .line 295
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->password:Ljava/lang/String;

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const/4 p2, 0x0

    :goto_2
    iput-boolean p2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasPassword:Z

    return-void
.end method

.method public setDup(Z)V
    .locals 1

    .line 317
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "CONNECT messages don\'t use the DUP flag."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setQos(Lio/rong/push/core/PushProtocalStack$QoS;)V
    .locals 1

    .line 327
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "CONNECT messages don\'t use the QoS flags."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRetained(Z)V
    .locals 1

    .line 322
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "CONNECT messages don\'t use the RETAIN flag."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setWill(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 300
    sget-object v0, Lio/rong/push/core/PushProtocalStack$QoS;->AT_MOST_ONCE:Lio/rong/push/core/PushProtocalStack$QoS;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->setWill(Ljava/lang/String;Ljava/lang/String;Lio/rong/push/core/PushProtocalStack$QoS;Z)V

    return-void
.end method

.method public setWill(Ljava/lang/String;Ljava/lang/String;Lio/rong/push/core/PushProtocalStack$QoS;Z)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-nez p2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    xor-int/2addr v2, v3

    if-nez v2, :cond_5

    if-nez p2, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    if-nez p3, :cond_3

    const/4 v3, 0x1

    goto :goto_3

    :cond_3
    const/4 v3, 0x0

    :goto_3
    xor-int/2addr v2, v3

    if-nez v2, :cond_5

    .line 308
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willTopic:Ljava/lang/String;

    .line 309
    iput-object p2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->will:Ljava/lang/String;

    .line 310
    iput-object p3, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willQoS:Lio/rong/push/core/PushProtocalStack$QoS;

    .line 311
    iput-boolean p4, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->retainWill:Z

    if-eqz p1, :cond_4

    goto :goto_4

    :cond_4
    const/4 v0, 0x0

    .line 312
    :goto_4
    iput-boolean v0, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasWill:Z

    return-void

    .line 305
    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Can\'t set willTopic, will or willQoS value independently"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected writeMessage(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 256
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 257
    iget-byte p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->protocolVersion:B

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->write(I)V

    .line 258
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->cleanSession:Z

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 259
    :goto_0
    iget-boolean v2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasWill:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    or-int/2addr p1, v2

    .line 260
    iget-object v2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willQoS:Lio/rong/push/core/PushProtocalStack$QoS;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    iget v2, v2, Lio/rong/push/core/PushProtocalStack$QoS;->val:I

    shl-int/lit8 v2, v2, 0x3

    :goto_2
    or-int/2addr p1, v2

    .line 261
    iget-boolean v2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->retainWill:Z

    if-eqz v2, :cond_3

    const/16 v2, 0x20

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    or-int/2addr p1, v2

    .line 262
    iget-boolean v2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasPassword:Z

    if-eqz v2, :cond_4

    const/16 v2, 0x40

    goto :goto_4

    :cond_4
    const/4 v2, 0x0

    :goto_4
    or-int/2addr p1, v2

    .line 263
    iget-boolean v2, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasUsername:Z

    if-eqz v2, :cond_5

    const/16 v1, 0x80

    :cond_5
    or-int/2addr p1, v1

    int-to-byte p1, p1

    .line 264
    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->write(I)V

    .line 265
    iget p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->keepAlive:I

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeChar(I)V

    .line 267
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->clientId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 268
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasWill:Z

    if-eqz p1, :cond_6

    .line 269
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->willTopic:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 270
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->will:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 272
    :cond_6
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasUsername:Z

    if-eqz p1, :cond_7

    .line 273
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->username:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 275
    :cond_7
    iget-boolean p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->hasPassword:Z

    if-eqz p1, :cond_8

    .line 276
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;->password:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 279
    :cond_8
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    return-void
.end method
