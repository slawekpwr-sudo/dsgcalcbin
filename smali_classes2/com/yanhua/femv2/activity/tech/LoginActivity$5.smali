.class Lcom/yanhua/femv2/activity/tech/LoginActivity$5;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/LoginActivity;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 273
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$5;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-static {p2, p1}, Lcom/yanhua/femv2/activity/tech/LoginActivity;->access$502(Lcom/yanhua/femv2/activity/tech/LoginActivity;Landroid/view/View;)Landroid/view/View;

    :cond_0
    return-void
.end method
