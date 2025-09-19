.class public Lio/rong/push/core/PushProtocalStack$ConnAckMessage;
.super Lio/rong/push/core/PushProtocalStack$Message;
.source "PushProtocalStack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/push/core/PushProtocalStack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConnAckMessage"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;
    }
.end annotation


# static fields
.field public static final MESSAGE_LENGTH:I = 0x2


# instance fields
.field private status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

.field private userId:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-direct {p0, v0}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Type;)V

    return-void
.end method

.method public constructor <init>(Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;)V
    .locals 1

    .line 48
    sget-object v0, Lio/rong/push/core/PushProtocalStack$Message$Type;->CONNACK:Lio/rong/push/core/PushProtocalStack$Message$Type;

    invoke-direct {p0, v0}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Type;)V

    if-eqz p1, :cond_0

    .line 52
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    return-void

    .line 50
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The status of ConnAskMessage can\'t be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1}, Lio/rong/push/core/PushProtocalStack$Message;-><init>(Lio/rong/push/core/PushProtocalStack$Message$Header;)V

    return-void
.end method


# virtual methods
.method public getStatus()Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;
    .locals 1

    .line 143
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    return-object v0
.end method

.method protected messageLength()I
    .locals 2

    .line 59
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    const/4 v1, 0x2

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 60
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    invoke-static {v0}, Lio/rong/push/core/PushProtocalStack$FormatUtil;->toWMtpString(Ljava/lang/String;)[B

    move-result-object v0

    array-length v0, v0

    add-int/2addr v1, v0

    :cond_0
    return v1
.end method

.method protected readMessage(Ljava/io/InputStream;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 69
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    .line 70
    invoke-virtual {p1}, Ljava/io/InputStream;->read()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const-string v0, "PushProtocol"

    const-string v1, "Unsupported CONNACK code"

    .line 94
    invoke-static {v0, v1}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->REDIRECT:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 91
    :pswitch_0
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->REDIRECT:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 88
    :pswitch_1
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->NOT_AUTHORIZED:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 85
    :pswitch_2
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->BAD_USERNAME_OR_PASSWORD:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 82
    :pswitch_3
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->SERVER_UNAVAILABLE:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 79
    :pswitch_4
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->IDENTIFIER_REJECTED:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 76
    :pswitch_5
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->UNACCEPTABLE_PROTOCOL_VERSION:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    goto :goto_0

    .line 73
    :pswitch_6
    sget-object v0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->ACCEPTED:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    iput-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    :goto_0
    const/4 v0, 0x2

    if-le p2, v0, :cond_0

    .line 100
    new-instance p2, Ljava/io/DataInputStream;

    invoke-direct {p2, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 101
    invoke-virtual {p2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public setDup(Z)V
    .locals 1

    .line 156
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "CONNACK messages don\'t use the DUP flag."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setQos(Lio/rong/push/core/PushProtocalStack$QoS;)V
    .locals 1

    .line 166
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "CONNACK messages don\'t use the QoS flags."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setRetained(Z)V
    .locals 1

    .line 161
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "CONNACK messages don\'t use the RETAIN flag."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setUserId(Ljava/lang/String;)V
    .locals 0

    .line 147
    iput-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    return-void
.end method

.method protected writeMessage(Ljava/io/OutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 108
    sget-object v1, Lio/rong/push/core/PushProtocalStack$1;->$SwitchMap$io$rong$push$core$PushProtocalStack$ConnAckMessage$ConnectionStatus:[I

    iget-object v2, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    invoke-virtual {v2}, Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;->ordinal()I

    move-result v2

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_0

    .line 131
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unsupported CONNACK message status: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->status:Lio/rong/push/core/PushProtocalStack$ConnAckMessage$ConnectionStatus;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PushProtocol"

    invoke-static {v1, v0}, Lio/rong/push/common/RLog;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x6

    .line 128
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x5

    .line 125
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x4

    .line 122
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :pswitch_3
    const/4 v0, 0x3

    .line 119
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :pswitch_4
    const/4 v0, 0x2

    .line 116
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :pswitch_5
    const/4 v0, 0x1

    .line 113
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    .line 110
    :pswitch_6
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    .line 135
    :goto_0
    iget-object v0, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 136
    new-instance v0, Ljava/io/DataOutputStream;

    invoke-direct {v0, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 137
    iget-object p1, p0, Lio/rong/push/core/PushProtocalStack$ConnAckMessage;->userId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
