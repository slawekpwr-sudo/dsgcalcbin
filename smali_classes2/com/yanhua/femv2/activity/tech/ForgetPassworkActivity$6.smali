.class Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$6;
.super Ljava/lang/Object;
.source "ForgetPassworkActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->registerFocusEvent(Landroid/widget/EditText;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;)V
    .locals 0

    .line 446
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 450
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;->access$202(Lcom/yanhua/femv2/activity/tech/ForgetPassworkActivity;Landroid/view/View;)Landroid/view/View;

    :cond_0
    return-void
.end method
