.class Lcom/yanhua/femv2/activity/TransLangActivity$9;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->exeTransLanguage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

.field final synthetic val$transString:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)V
    .locals 0

    .line 330
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    iput-object p2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->val$transString:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 333
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->val$transString:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 334
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1100(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/EditText;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->val$transString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 336
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$700(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/yanhua/femv2/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 337
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$700(Lcom/yanhua/femv2/activity/TransLangActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    .line 338
    invoke-static {v1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1200(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v2

    invoke-virtual {v2}, Lcom/youdao/sdk/ydtranslate/Translate;->getFrom()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLanguageFromLangCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 337
    invoke-static {v2}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLocalLanguageFromLangName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$600(Lcom/yanhua/femv2/activity/TransLangActivity;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 339
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1200(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/sdk/ydtranslate/Translate;->getFrom()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/youdao/sdk/app/Language;->getLanguage(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object v0

    invoke-virtual {v0}, Lcom/youdao/sdk/app/Language;->getName()Ljava/lang/String;

    move-result-object v0

    .line 340
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$1200(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/youdao/sdk/ydtranslate/Translate;

    move-result-object v1

    invoke-virtual {v1}, Lcom/youdao/sdk/ydtranslate/Translate;->getTo()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/youdao/sdk/app/Language;->getLanguage(Ljava/lang/String;)Lcom/youdao/sdk/app/Language;

    move-result-object v1

    invoke-virtual {v1}, Lcom/youdao/sdk/app/Language;->getName()Ljava/lang/String;

    move-result-object v1

    .line 341
    invoke-static {v0}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLangIndexFromLangName(Ljava/lang/String;)I

    move-result v0

    .line 342
    invoke-static {v1}, Lcom/yanhua/femv2/support/TranslateLanguage;->getLangIndexFromLangName(Ljava/lang/String;)I

    move-result v1

    .line 343
    iget-object v2, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v2}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$300(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->setSelectOptions(II)V

    .line 344
    iget-object v1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {v1, v0}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$402(Lcom/yanhua/femv2/activity/TransLangActivity;I)I

    goto :goto_0

    .line 347
    :cond_0
    iget-object v0, p0, Lcom/yanhua/femv2/activity/TransLangActivity$9;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    const v1, 0x7f10055f

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    sget-object v4, Lcom/yanhua/femv2/support/TranslateLanguage;->ErrorMsg:Ljava/lang/String;

    aput-object v4, v2, v3

    .line 348
    invoke-virtual {v0, v1, v2}, Lcom/yanhua/femv2/activity/TransLangActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 347
    invoke-static {v0, v1}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
