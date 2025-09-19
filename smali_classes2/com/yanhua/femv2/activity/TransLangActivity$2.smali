.class Lcom/yanhua/femv2/activity/TransLangActivity$2;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TransLangActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TransLangActivity;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$2;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 106
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$2;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$200(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/EditText;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$002(Lcom/yanhua/femv2/activity/TransLangActivity;Landroid/widget/EditText;)Landroid/widget/EditText;

    :cond_0
    return-void
.end method
