.class Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;
.super Landroid/widget/BaseAdapter;
.source "DevSelectDlg.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V
    .locals 0

    .line 242
    iput-object p1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_1

    .line 247
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :cond_0
    return v1

    .line 249
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    :cond_2
    return v1
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 2

    const/4 v0, 0x0

    .line 256
    :try_start_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)I

    move-result v1

    if-gez v1, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-le v1, p1, :cond_0

    .line 257
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    goto :goto_0

    .line 258
    :cond_0
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-le v1, p1, :cond_1

    .line 259
    iget-object v1, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v1}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-object v0

    :catch_0
    move-exception p1

    .line 262
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    return-object v0
.end method

.method public getItemId(I)J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    if-eqz p2, :cond_0

    .line 277
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$Holder;

    goto :goto_0

    .line 279
    :cond_0
    iget-object p2, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    iget-object p2, p2, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c0086

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 280
    new-instance p3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$Holder;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-direct {p3, v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$Holder;-><init>(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)V

    const v0, 0x7f090116

    .line 281
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$Holder;->menuItem:Landroid/widget/TextView;

    .line 282
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 286
    :goto_0
    :try_start_0
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$000(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)I

    move-result v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "name"

    if-gez v0, :cond_1

    .line 287
    :try_start_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$200(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 289
    :cond_1
    iget-object v0, p0, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$MyAdapter;->this$0:Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;

    invoke-static {v0}, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;->access$100(Lcom/yanhua/femv2/ui/dlg/DevSelectDlg;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 292
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    const-string p1, ""

    .line 295
    :goto_1
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 296
    new-instance p1, Landroid/text/style/UnderlineSpan;

    invoke-direct {p1}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v1

    const/16 v2, 0x21

    const/4 v3, 0x0

    invoke-interface {v0, p1, v3, v1, v2}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 297
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    const/high16 v1, -0x10000

    invoke-direct {p1, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v1

    invoke-interface {v0, p1, v3, v1, v2}, Landroid/text/Spannable;->setSpan(Ljava/lang/Object;III)V

    .line 298
    iget-object p1, p3, Lcom/yanhua/femv2/ui/dlg/DevSelectDlg$Holder;->menuItem:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method
