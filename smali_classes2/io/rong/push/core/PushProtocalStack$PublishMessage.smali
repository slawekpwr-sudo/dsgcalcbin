.class public Lio/rong/push/core/PushProtocalStack$PublishMessage;
.super Lio/rong/push/core/PushProtocalStack$RetryableMessage;
.source "PushProtocalStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushProtocalStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PublishMessage"
.end annotation


# instance fields
.field private data:[B

.field private date:I

.field private targetId:Ljava/lang/String;

.field private topic:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 779
    invoke-direct {p0, p1}, Lio/rong/push/core/PushProtocalStack$RetryableMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    return-void
.end method


# virtual methods
.method public getData()[B
    .locals 1

    .line 816
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->data:[B

    return-object v0
.end method

.method public getDataAsString()Ljava/lang/String;
    .locals 1

    .line 828
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->data:[B

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 830
    :cond_0
    invoke-static {v0}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getServerTime()I
    .locals 1

    .line 820
    iget v0, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->date:I

    return v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 824
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->targetId:Ljava/lang/String;

    return-object v0
.end method

.method public getTopic()Ljava/lang/String;
    .locals 1

    .line 812
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->topic:Ljava/lang/String;

    return-object v0
.end method

.method protected messageLength()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected readMessage(Ljava/io/InputStream;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 795
    new-instance v0, Ljava/io/DataInputStream;

    invoke-direct {v0, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 796
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readLong()J

    .line 797
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v1

    iput v1, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->date:I

    .line 798
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->topic:Ljava/lang/String;

    .line 799
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->targetId:Ljava/lang/String;

    .line 800
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->topic:Ljava/lang/String;

    invoke-static {v1}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v1

    array-length v1, v1

    add-int/lit8 v1, v1, 0xe

    .line 801
    iget-object v2, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->targetId:Ljava/lang/String;

    invoke-static {v2}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v2

    array-length v2, v2

    add-int/2addr v1, v2

    .line 802
    invoke-super {p0, p1, p2}, Lio/rong/push/core/PushProtocalStack$RetryableMessage;->readMessage(Ljava/io/InputStream;I)V

    if-lt p2, v1, :cond_0

    sub-int/2addr p2, v1

    .line 804
    new-array p1, p2, [B

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->data:[B

    .line 805
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$PublishMessage;->data:[B

    invoke-virtual {v0, p1}, Ljava/io/DataInputStream;->read([B)I

    goto :goto_0

    .line 807
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "error msgLength. msgLength:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "pos:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PushProtocal"

    invoke-static {p2, p1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method protected writeMessage(Ljava/io/OutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 789
    invoke-super {p0, p1}, Lio/rong/push/core/PushProtocalStack$RetryableMessage;->writeMessage(Ljava/io/OutputStream;)V

    return-void
.end method
