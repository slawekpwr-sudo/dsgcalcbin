.class public Lcom/yanhua/femv2/xml/mode/Columns$System;
.super Ljava/lang/Object;
.source "Columns.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/yanhua/femv2/xml/mode/Columns;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "System"
.end annotation


# static fields
.field public static final KEY_INDEX:Ljava/lang/String; = "idx"

.field public static final KEY_NODEADDRESS:Ljava/lang/String; = "nodeaddress"

.field public static final KEY_SYSTEMID:Ljava/lang/String; = "systemid"

.field public static final KEY_SYSTEMNAME:Ljava/lang/String; = "systemname"

.field private static mColumns:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 104
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/yanhua/femv2/xml/mode/Columns$System;->mColumns:Ljava/util/ArrayList;

    .line 106
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$System;->mColumns:Ljava/util/ArrayList;

    const-string v1, "idx"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 107
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$System;->mColumns:Ljava/util/ArrayList;

    const-string v1, "systemname"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$System;->mColumns:Ljava/util/ArrayList;

    const-string v1, "systemid"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 109
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$System;->mColumns:Ljava/util/ArrayList;

    const-string v1, "nodeaddress"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getColumns()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 113
    sget-object v0, Lcom/yanhua/femv2/xml/mode/Columns$System;->mColumns:Ljava/util/ArrayList;

    return-object v0
.end method
