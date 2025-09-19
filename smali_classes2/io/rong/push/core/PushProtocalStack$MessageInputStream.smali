.class public Lio/rong/push/core/PushProtocalStack$MessageInputStream;
.super Ljava/lang/Object;
.source "PushProtocalStack.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushProtocalStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MessageInputStream"
.end annotation


# instance fields
.field private in:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 0

    .line 665
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 666
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$MessageInputStream;->in:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 714
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$MessageInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public readMessage()Lio/rong/push/core/PushProtocalStack$Message;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 670
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$MessageInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    int-to-byte v0, v0

    .line 672
    new-instance v1, Lio/rong/push/core/PushProtocalStack$Message$Header;

    invoke-direct {v1, v0}, Lio/rong/push/core/PushProtocalStack$Message$Header;-><init>(B)V

    .line 674
    invoke-virtual {v1}, Lio/rong/push/core/PushProtocalStack$Message$Header;->getType()Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 677
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "receive message type:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lio/rong/push/core/PushProtocalStack$Message$Header;->getType()Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "PushProtocalStack"

    invoke-static {v3, v0}, Lio/rong/push/common/RLog;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 678
    sget-object v0, Lio/rong/push/core/PushProtocalStack$1;->$SwitchMap$io$rong$push$core$PushProtocalStack$Message$Type:[I

    invoke-virtual {v1}, Lio/rong/push/core/PushProtocalStack$Message$Header;->getType()Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v4

    invoke-virtual {v4}, Lio/rong/push/core/PushProtocalStack$Message$Type;->ordinal()I

    move-result v4

    aget v0, v0, v4

    packed-switch v0, :pswitch_data_0

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No support for deserializing"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lio/rong/push/core/PushProtocalStack$Message$Header;->getType()Lio/rong/push/core/PushProtocalStack$Message$Type;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "messages"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 702
    :pswitch_0
    new-instance v0, Lio/rong/push/core/PushProtocalStack$QueryAckMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$QueryAckMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 699
    :pswitch_1
    new-instance v0, Lio/rong/push/core/PushProtocalStack$QueryMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$QueryMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 696
    :pswitch_2
    new-instance v0, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$DisconnectMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 693
    :pswitch_3
    new-instance v0, Lio/rong/push/core/PushProtocalStack$PingReqMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$PingReqMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 690
    :pswitch_4
    new-instance v0, Lio/rong/push/core/PushProtocalStack$ConnectMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$ConnectMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 687
    :pswitch_5
    new-instance v0, Lio/rong/push/core/PushProtocalStack$PingRespMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$PingRespMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 683
    :pswitch_6
    new-instance v0, Lio/rong/push/core/PushProtocalStack$PublishMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$PublishMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    goto :goto_0

    .line 680
    :pswitch_7
    new-instance v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;

    invoke-direct {v0, v1}, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    .line 708
    :goto_0
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$MessageInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    .line 709
    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$MessageInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Lio/rong/push/core/PushProtocalStack$Message;->read(Ljava/io/InputStream;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
