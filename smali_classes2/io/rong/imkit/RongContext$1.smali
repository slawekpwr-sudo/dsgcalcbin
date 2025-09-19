.class Lio/rong/imkit/RongContext$1;
.super Lio/rong/imkit/cache/RongCacheWrap;
.source "RongContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongContext;->initCache()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lio/rong/imkit/cache/RongCacheWrap<",
        "Ljava/lang/String;",
        "Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;",
        ">;"
    }
.end annotation


# instance fields
.field mRequests:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/rong/imkit/RongContext;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongContext;Lio/rong/imkit/RongContext;I)V
    .locals 0

    .line 200
    iput-object p1, p0, Lio/rong/imkit/RongContext$1;->this$0:Lio/rong/imkit/RongContext;

    invoke-direct {p0, p2, p3}, Lio/rong/imkit/cache/RongCacheWrap;-><init>(Lio/rong/imkit/RongContext;I)V

    .line 201
    new-instance p1, Ljava/util/Vector;

    invoke-direct {p1}, Ljava/util/Vector;-><init>()V

    iput-object p1, p0, Lio/rong/imkit/RongContext$1;->mRequests:Ljava/util/Vector;

    return-void
.end method

.method static synthetic access$000(Lio/rong/imkit/RongContext$1;)Lio/rong/imkit/RongContext;
    .locals 0

    .line 200
    invoke-virtual {p0}, Lio/rong/imkit/RongContext$1;->getContext()Lio/rong/imkit/RongContext;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public obtainValue(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;
    .locals 3

    .line 206
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 209
    :cond_0
    iget-object v0, p0, Lio/rong/imkit/RongContext$1;->mRequests:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object v1

    .line 211
    :cond_1
    iget-object v0, p0, Lio/rong/imkit/RongContext$1;->mRequests:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    .line 213
    iget-object v0, p0, Lio/rong/imkit/RongContext$1;->this$0:Lio/rong/imkit/RongContext;

    iget-object v0, v0, Lio/rong/imkit/RongContext;->mHandler:Landroid/os/Handler;

    new-instance v2, Lio/rong/imkit/RongContext$1$1;

    invoke-direct {v2, p0, p1}, Lio/rong/imkit/RongContext$1$1;-><init>(Lio/rong/imkit/RongContext$1;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-object v1
.end method

.method public bridge synthetic obtainValue(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 200
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lio/rong/imkit/RongContext$1;->obtainValue(Ljava/lang/String;)Lio/rong/imlib/model/Conversation$ConversationNotificationStatus;

    move-result-object p1

    return-object p1
.end method
