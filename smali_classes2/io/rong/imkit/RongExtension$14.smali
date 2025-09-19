.class Lio/rong/imkit/RongExtension$14;
.super Ljava/lang/Object;
.source "RongExtension.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongExtension;->initView()V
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

    .line 905
    iput-object p1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 908
    iget-object v0, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {v0}, Lio/rong/imkit/RongExtension;->access$200(Lio/rong/imkit/RongExtension;)Lio/rong/imkit/IExtensionClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 909
    iget-object v0, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {v0}, Lio/rong/imkit/RongExtension;->access$200(Lio/rong/imkit/RongExtension;)Lio/rong/imkit/IExtensionClickListener;

    move-result-object v0

    iget-object v1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-interface {v0, p1, v1}, Lio/rong/imkit/IExtensionClickListener;->onEmoticonToggleClick(Landroid/view/View;Landroid/view/ViewGroup;)V

    .line 911
    :cond_0
    iget-object p1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$1900(Lio/rong/imkit/RongExtension;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 912
    iget-object p1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$1500(Lio/rong/imkit/RongExtension;)V

    .line 913
    iget-object p1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-virtual {p1}, Lio/rong/imkit/RongExtension;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/rong/imkit/RongExtension$14$1;

    invoke-direct {v0, p0}, Lio/rong/imkit/RongExtension$14$1;-><init>(Lio/rong/imkit/RongExtension$14;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 920
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$2000(Lio/rong/imkit/RongExtension;)V

    .line 922
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/RongExtension$14;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$800(Lio/rong/imkit/RongExtension;)V

    return-void
.end method
