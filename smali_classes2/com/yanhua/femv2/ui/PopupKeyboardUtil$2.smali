.class Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;
.super Ljava/lang/Object;
.source "PopupKeyboardUtil.java"

# interfaces
.implements Landroid/inputmethodservice/KeyboardView$OnKeyboardActionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/PopupKeyboardUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKey(I[I)V
    .locals 1

    .line 192
    iget-object p2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->access$000(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)Landroid/widget/EditText;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 193
    iget-object p2, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-static {p2}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->access$000(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p2, p1, v0}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->access$100(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;ILandroid/widget/EditText;)V

    .line 195
    :cond_0
    iget-object p1, p0, Lcom/yanhua/femv2/ui/PopupKeyboardUtil$2;->this$0:Lcom/yanhua/femv2/ui/PopupKeyboardUtil;

    invoke-static {p1}, Lcom/yanhua/femv2/ui/PopupKeyboardUtil;->access$200(Lcom/yanhua/femv2/ui/PopupKeyboardUtil;)Landroid/inputmethodservice/KeyboardView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/inputmethodservice/KeyboardView;->postInvalidate()V

    return-void
.end method

.method public onPress(I)V
    .locals 0

    return-void
.end method

.method public onRelease(I)V
    .locals 0

    return-void
.end method

.method public onText(Ljava/lang/CharSequence;)V
    .locals 0

    return-void
.end method

.method public swipeDown()V
    .locals 0

    return-void
.end method

.method public swipeLeft()V
    .locals 0

    return-void
.end method

.method public swipeRight()V
    .locals 0

    return-void
.end method

.method public swipeUp()V
    .locals 0

    return-void
.end method
