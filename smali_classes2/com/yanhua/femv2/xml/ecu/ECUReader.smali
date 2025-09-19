.class public Lcom/yanhua/femv2/xml/ecu/ECUReader;
.super Ljava/lang/Object;
.source "ECUReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ReadTxt(Ljava/lang/String;Lcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    .line 26
    :cond_0
    invoke-static {p0}, Lcom/yanhua/femv2/xml/FileUtil;->ExistFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 33
    :cond_1
    invoke-static {}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->getElementCount()I

    move-result v2

    .line 36
    new-instance v0, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;

    invoke-direct {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;-><init>()V

    .line 37
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getStartwith()Ljava/util/ArrayList;

    move-result-object v1

    const-string v3, "DBECUFILEVER"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getStartwith()Ljava/util/ArrayList;

    move-result-object v1

    const-string v3, "//"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 39
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getStartwith()Ljava/util/ArrayList;

    move-result-object v1

    const-string v3, ">END"

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getStartwith()Ljava/util/ArrayList;

    move-result-object v1

    const-string v4, "END"

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 42
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getSEquals()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getContains()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 45
    invoke-virtual {v0}, Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;->getContains()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "pakid"

    .line 47
    invoke-static {v1}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->ElementPosition(Ljava/lang/String;)I

    move-result v8

    const-string v1, "pakpos"

    .line 48
    invoke-static {v1}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->ElementPosition(Ljava/lang/String;)I

    move-result v9

    const-string v1, "pid"

    .line 49
    invoke-static {v1}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->ElementPosition(Ljava/lang/String;)I

    move-result v4

    const-string v1, "supid"

    .line 50
    invoke-static {v1}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->ElementPosition(Ljava/lang/String;)I

    move-result v5

    const-string v1, "type"

    .line 51
    invoke-static {v1}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->ElementPosition(Ljava/lang/String;)I

    move-result v6

    const-string v1, "group"

    .line 52
    invoke-static {v1}, Lcom/yanhua/femv2/xml/mode/Columns$ECU;->ElementPosition(Ljava/lang/String;)I

    move-result v7

    .line 54
    new-instance v10, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;

    move-object v1, v10

    move-object v3, p1

    invoke-direct/range {v1 .. v9}, Lcom/yanhua/femv2/xml/ecu/ECUReader$1;-><init>(ILcom/yanhua/femv2/xml/ecu/ECUReader$IProcTxt;IIIIII)V

    invoke-static {p0, v0, v10}, Lcom/yanhua/femv2/xml/reader/LineReader;->ReadLine(Ljava/lang/String;Lcom/yanhua/femv2/xml/reader/ExcludeLineKey;Lcom/yanhua/femv2/xml/reader/LineReader$ILineReaderProcLine;)V

    return-void
.end method

.method private static ToUpper([Ljava/lang/String;IIIIII)[Ljava/lang/String;
    .locals 1

    .line 69
    aget-object v0, p0, p1

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, p1

    .line 70
    aget-object p1, p0, p2

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, p2

    .line 71
    aget-object p1, p0, p3

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, p3

    .line 72
    aget-object p1, p0, p4

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\t"

    const-string p3, " "

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, p4

    .line 73
    aget-object p1, p0, p5

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, p5

    .line 74
    aget-object p1, p0, p6

    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    aput-object p1, p0, p6

    return-object p0
.end method

.method static synthetic access$000([Ljava/lang/String;IIIIII)[Ljava/lang/String;
    .locals 0

    .line 16
    invoke-static/range {p0 .. p6}, Lcom/yanhua/femv2/xml/ecu/ECUReader;->ToUpper([Ljava/lang/String;IIIIII)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
