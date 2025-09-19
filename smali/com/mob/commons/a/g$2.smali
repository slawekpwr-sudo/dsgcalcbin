.class Lcom/mob/commons/a/g$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/mob/tools/utils/DH$DHResponder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mob/commons/a/g;->a(Ljava/util/ArrayList;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljava/util/ArrayList;

.field final synthetic c:Lcom/mob/commons/a/g;


# direct methods
.method constructor <init>(Lcom/mob/commons/a/g;ILjava/util/ArrayList;)V
    .locals 0

    .line 68
    iput-object p1, p0, Lcom/mob/commons/a/g$2;->c:Lcom/mob/commons/a/g;

    iput p2, p0, Lcom/mob/commons/a/g$2;->a:I

    iput-object p3, p0, Lcom/mob/commons/a/g$2;->b:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResponse(Lcom/mob/tools/utils/DH$DHResponse;)V
    .locals 4

    const/4 v0, 0x0

    new-array v0, v0, [I

    .line 71
    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/DH$DHResponse;->getLocation([I)Landroid/location/Location;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 74
    iget-object v1, p0, Lcom/mob/commons/a/g$2;->c:Lcom/mob/commons/a/g;

    invoke-virtual {v1, v0}, Lcom/mob/commons/a/g;->a(Landroid/location/Location;)Ljava/util/HashMap;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 76
    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 77
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getSSID()Ljava/lang/String;

    move-result-object v2

    .line 78
    invoke-virtual {p1}, Lcom/mob/tools/utils/DH$DHResponse;->getBssid()Ljava/lang/String;

    move-result-object p1

    .line 79
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "cbsmt"

    .line 80
    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    :cond_0
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "cssmt"

    .line 83
    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    :cond_1
    iget-object p1, p0, Lcom/mob/commons/a/g$2;->c:Lcom/mob/commons/a/g;

    invoke-virtual {p1}, Lcom/mob/commons/a/g;->f()Z

    move-result p1

    const/4 v2, 0x1

    const-string v3, "pt"

    if-eqz p1, :cond_2

    .line 86
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    .line 88
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    :goto_0
    iget p1, p0, Lcom/mob/commons/a/g$2;->a:I

    if-ne p1, v2, :cond_3

    .line 92
    invoke-static {}, Lcom/mob/tools/utils/c;->a()Lcom/mob/tools/utils/c;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/mob/tools/utils/c;->a(Landroid/location/Location;)V

    .line 94
    :cond_3
    iget p1, p0, Lcom/mob/commons/a/g$2;->a:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v0, "lctpmt"

    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    iget-object p1, p0, Lcom/mob/commons/a/g$2;->b:Ljava/util/ArrayList;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 96
    iget-object p1, p0, Lcom/mob/commons/a/g$2;->b:Ljava/util/ArrayList;

    const-string/jumbo v0, "wilmt"

    invoke-virtual {v1, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :cond_4
    iget-object p1, p0, Lcom/mob/commons/a/g$2;->c:Lcom/mob/commons/a/g;

    const-string v0, "LCMT"

    invoke-virtual {p1, v0, v1}, Lcom/mob/commons/a/g;->a(Ljava/lang/String;Ljava/util/HashMap;)V

    :cond_5
    return-void
.end method
