.class Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$1;
.super Ljava/lang/Object;
.source "IContainerItemProvider.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;->onItemLongClick(Landroid/view/View;ILio/rong/imlib/model/MessageContent;Lio/rong/imkit/model/UIMessage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lio/rong/imkit/widget/provider/MessageItemLongClickAction;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;


# direct methods
.method constructor <init>(Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$1;->this$0:Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)I
    .locals 0

    .line 128
    iget p2, p2, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->priority:I

    iget p1, p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;->priority:I

    sub-int/2addr p2, p1

    return p2
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 124
    check-cast p1, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    check-cast p2, Lio/rong/imkit/widget/provider/MessageItemLongClickAction;

    invoke-virtual {p0, p1, p2}, Lio/rong/imkit/widget/provider/IContainerItemProvider$MessageProvider$1;->compare(Lio/rong/imkit/widget/provider/MessageItemLongClickAction;Lio/rong/imkit/widget/provider/MessageItemLongClickAction;)I

    move-result p1

    return p1
.end method
