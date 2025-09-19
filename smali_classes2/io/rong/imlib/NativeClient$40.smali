.class Lio/rong/imlib/NativeClient$40;
.super Ljava/lang/Object;
.source "NativeClient.java"

# interfaces
.implements Lio/rong/imlib/NativeObject$ChatroomInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imlib/NativeClient;->queryChatRoomInfo(Ljava/lang/String;IILio/rong/imlib/NativeClient$IResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imlib/NativeClient;

.field final synthetic val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

.field final synthetic val$id:Ljava/lang/String;


# direct methods
.method constructor <init>(Lio/rong/imlib/NativeClient;Ljava/lang/String;Lio/rong/imlib/NativeClient$IResultCallback;)V
    .locals 0

    .line 2814
    iput-object p1, p0, Lio/rong/imlib/NativeClient$40;->this$0:Lio/rong/imlib/NativeClient;

    iput-object p2, p0, Lio/rong/imlib/NativeClient$40;->val$id:Ljava/lang/String;

    iput-object p3, p0, Lio/rong/imlib/NativeClient$40;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnError(I)V
    .locals 1

    .line 2835
    iget-object v0, p0, Lio/rong/imlib/NativeClient$40;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-interface {v0, p1}, Lio/rong/imlib/NativeClient$IResultCallback;->onError(I)V

    return-void
.end method

.method public OnSuccess(I[Lio/rong/imlib/NativeObject$UserInfo;)V
    .locals 5

    .line 2817
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p2, :cond_0

    const/4 v1, 0x0

    .line 2819
    :goto_0
    array-length v2, p2

    if-ge v1, v2, :cond_0

    .line 2820
    new-instance v2, Lio/rong/imlib/model/ChatRoomMemberInfo;

    invoke-direct {v2}, Lio/rong/imlib/model/ChatRoomMemberInfo;-><init>()V

    .line 2821
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lio/rong/imlib/NativeObject$UserInfo;->getUserId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lio/rong/imlib/model/ChatRoomMemberInfo;->setUserId(Ljava/lang/String;)V

    .line 2822
    aget-object v3, p2, v1

    invoke-virtual {v3}, Lio/rong/imlib/NativeObject$UserInfo;->getJoinTime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lio/rong/imlib/model/ChatRoomMemberInfo;->setJoinTime(J)V

    .line 2823
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2826
    :cond_0
    new-instance p2, Lio/rong/imlib/model/ChatRoomInfo;

    invoke-direct {p2}, Lio/rong/imlib/model/ChatRoomInfo;-><init>()V

    .line 2827
    iget-object v1, p0, Lio/rong/imlib/NativeClient$40;->val$id:Ljava/lang/String;

    invoke-virtual {p2, v1}, Lio/rong/imlib/model/ChatRoomInfo;->setChatRoomId(Ljava/lang/String;)V

    .line 2828
    invoke-virtual {p2, p1}, Lio/rong/imlib/model/ChatRoomInfo;->setTotalMemberCount(I)V

    .line 2829
    invoke-virtual {p2, v0}, Lio/rong/imlib/model/ChatRoomInfo;->setMemberInfo(Ljava/util/List;)V

    .line 2830
    iget-object p1, p0, Lio/rong/imlib/NativeClient$40;->val$callback:Lio/rong/imlib/NativeClient$IResultCallback;

    invoke-interface {p1, p2}, Lio/rong/imlib/NativeClient$IResultCallback;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method
