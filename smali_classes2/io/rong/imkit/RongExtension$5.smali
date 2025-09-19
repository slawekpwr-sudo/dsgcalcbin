.class Lio/rong/imkit/RongExtension$5;
.super Ljava/lang/Object;
.source "RongExtension.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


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

    .line 731
    iput-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 734
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_2

    .line 735
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$200(Lio/rong/imkit/RongExtension;)Lio/rong/imkit/IExtensionClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 736
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$200(Lio/rong/imkit/RongExtension;)Lio/rong/imkit/IExtensionClickListener;

    move-result-object p1

    iget-object v0, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {v0}, Lio/rong/imkit/RongExtension;->access$500(Lio/rong/imkit/RongExtension;)Landroid/widget/EditText;

    move-result-object v0

    invoke-interface {p1, v0}, Lio/rong/imkit/IExtensionClickListener;->onEditTextClick(Landroid/widget/EditText;)V

    .line 737
    :cond_0
    sget-object p1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    const-string v0, "meizu"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 738
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$500(Lio/rong/imkit/RongExtension;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 739
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$600(Lio/rong/imkit/RongExtension;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setSelected(Z)V

    .line 740
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    iput-boolean v0, p1, Lio/rong/imkit/RongExtension;->isKeyBoardActive:Z

    goto :goto_0

    .line 742
    :cond_1
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$700(Lio/rong/imkit/RongExtension;)V

    .line 744
    :goto_0
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$300(Lio/rong/imkit/RongExtension;)Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setSelected(Z)V

    .line 745
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$800(Lio/rong/imkit/RongExtension;)V

    .line 746
    iget-object p1, p0, Lio/rong/imkit/RongExtension$5;->this$0:Lio/rong/imkit/RongExtension;

    invoke-static {p1}, Lio/rong/imkit/RongExtension;->access$900(Lio/rong/imkit/RongExtension;)V

    :cond_2
    return p2
.end method
