.class Lcom/yanhua/femv2/activity/TransLangActivity$3;
.super Ljava/lang/Object;
.source "TransLangActivity.java"

# interfaces
.implements Lcom/bigkoo/pickerview/listener/CustomListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/TransLangActivity;->initPickView()V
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

    .line 261
    iput-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$3;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public customLayout(Landroid/view/View;)V
    .locals 0

    .line 265
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$3;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$300(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 266
    iget-object p1, p0, Lcom/yanhua/femv2/activity/TransLangActivity$3;->this$0:Lcom/yanhua/femv2/activity/TransLangActivity;

    invoke-static {p1}, Lcom/yanhua/femv2/activity/TransLangActivity;->access$300(Lcom/yanhua/femv2/activity/TransLangActivity;)Lcom/bigkoo/pickerview/view/OptionsPickerView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/bigkoo/pickerview/view/OptionsPickerView;->returnData()V

    :cond_0
    return-void
.end method
