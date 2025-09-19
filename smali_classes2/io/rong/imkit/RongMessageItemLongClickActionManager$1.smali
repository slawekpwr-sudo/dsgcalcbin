.class Lio/rong/imkit/RongMessageItemLongClickActionManager$1;
.super Ljava/lang/Object;
.source "RongMessageItemLongClickActionManager.java"

# interfaces
.implements Lio/rong/imkit/widget/provider/MessageItemLongClickAction$Filter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongMessageItemLongClickActionManager;->initCommonMessageItemLongClickActions()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongMessageItemLongClickActionManager;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lio/rong/imkit/RongMessageItemLongClickActionManager$1;->this$0:Lio/rong/imkit/RongMessageItemLongClickActionManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public filter(Lio/rong/imkit/model/UIMessage;)Z
    .locals 0

    .line 114
    invoke-virtual {p1}, Lio/rong/imkit/model/UIMessage;->getContent()Lio/rong/imlib/model/MessageContent;

    move-result-object p1

    instance-of p1, p1, Lio/rong/message/TextMessage;

    return p1
.end method
