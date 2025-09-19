.class Lcom/yanhua/femv2/activity/tech/LoginActivity$6;
.super Ljava/lang/Object;
.source "LoginActivity.java"

# interfaces
.implements Lme/kareluo/ui/OptionMenuView$OnOptionMenuClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/LoginActivity;->proAccountDropDown()V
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

    .line 342
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOptionMenuClick(ILme/kareluo/ui/OptionMenu;)Z
    .locals 2

    .line 345
    invoke-virtual {p2}, Lme/kareluo/ui/OptionMenu;->getTitle()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p2, " "

    .line 348
    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 349
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/LoginActivity;->zoneTextView:Landroid/widget/TextView;

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget-object p2, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object p2, p2, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    array-length v0, p1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    aget-object p1, p1, v0

    invoke-virtual {p2, p1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 352
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/LoginActivity$6;->this$0:Lcom/yanhua/femv2/activity/tech/LoginActivity;

    iget-object p1, p1, Lcom/yanhua/femv2/activity/tech/LoginActivity;->phoneNumberEt:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->clearFocus()V

    return v1
.end method
