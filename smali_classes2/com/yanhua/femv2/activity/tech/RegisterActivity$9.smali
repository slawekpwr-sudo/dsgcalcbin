.class Lcom/yanhua/femv2/activity/tech/RegisterActivity$9;
.super Ljava/lang/Object;
.source "RegisterActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/RegisterActivity;->registerFocusEvent(Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/RegisterActivity;)V
    .locals 0

    .line 738
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 742
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/RegisterActivity$9;->this$0:Lcom/yanhua/femv2/activity/tech/RegisterActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/tech/RegisterActivity;->access$402(Lcom/yanhua/femv2/activity/tech/RegisterActivity;Landroid/view/View;)Landroid/view/View;

    :cond_0
    return-void
.end method
