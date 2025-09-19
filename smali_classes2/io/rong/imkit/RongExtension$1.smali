.class Lio/rong/imkit/RongExtension$1;
.super Ljava/lang/Object;
.source "RongExtension.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongExtension;->setMenuVisibility(ILjava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongExtension;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongExtension;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lio/rong/imkit/RongExtension$1;->this$0:Lio/rong/imkit/RongExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 264
    iget-object p1, p0, Lio/rong/imkit/RongExtension$1;->this$0:Lio/rong/imkit/RongExtension;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lio/rong/imkit/RongExtension;->access$000(Lio/rong/imkit/RongExtension;I)V

    .line 265
    iget-object p1, p0, Lio/rong/imkit/RongExtension$1;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$100(Lio/rong/imkit/RongExtension;)Landroid/view/ViewGroup;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    return-void
.end method
