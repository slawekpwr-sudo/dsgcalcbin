.class public Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;
.super Ljava/lang/Object;
.source "Event.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/rong/imkit/model/Event;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RemoteMessageRecallEvent"
.end annotation


# instance fields
.field private mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

.field private mMessageId:I

.field private mRecallNotificationMessage:Lio/rong/message/RecallNotificationMessage;

.field private mRecallSuccess:Z

.field private mTargetId:Ljava/lang/String;


# direct methods
.method public constructor <init>(ILio/rong/imlib/model/Conversation$ConversationType;Lio/rong/message/RecallNotificationMessage;ZLjava/lang/String;)V
    .locals 0

    .line 869
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 870
    iput p1, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mMessageId:I

    .line 871
    iput-object p3, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mRecallNotificationMessage:Lio/rong/message/RecallNotificationMessage;

    .line 872
    iput-boolean p4, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mRecallSuccess:Z

    .line 873
    iput-object p2, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    .line 874
    iput-object p5, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mTargetId:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getConversationType()Lio/rong/imlib/model/Conversation$ConversationType;
    .locals 1

    .line 859
    iget-object v0, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mConversationType:Lio/rong/imlib/model/Conversation$ConversationType;

    return-object v0
.end method

.method public getMessageId()I
    .locals 1

    .line 855
    iget v0, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mMessageId:I

    return v0
.end method

.method public getRecallNotificationMessage()Lio/rong/message/RecallNotificationMessage;
    .locals 1

    .line 862
    iget-object v0, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mRecallNotificationMessage:Lio/rong/message/RecallNotificationMessage;

    return-object v0
.end method

.method public getTargetId()Ljava/lang/String;
    .locals 1

    .line 878
    iget-object v0, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mTargetId:Ljava/lang/String;

    return-object v0
.end method

.method public isRecallSuccess()Z
    .locals 1

    .line 866
    iget-boolean v0, p0, Lio/rong/imkit/model/Event$RemoteMessageRecallEvent;->mRecallSuccess:Z

    return v0
.end method
