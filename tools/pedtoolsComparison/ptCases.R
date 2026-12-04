## Copyright(c) 2017-2026 R. Mark Sharp
## This file is part of pedkindraw
##
## The timed cases of docs/research/pedkindraw-pedtools-comparison-2026-12.md
## (pedkindraw S112): each computation that pedkindraw and pedtools (with its
## companion ribd for kinship) both have, one case per package, on the speed
## vignette's pedigrees (tools/timing/data). A research script, like
## tools/gapCases.R: it has no tests of its own; the document's agreement
## section (ptAgreement.R) checks that each pair of calls answers the same
## question on the same input.
##
## A case is a list: id, computation (the words the document's tables use),
## package ("pedkindraw" or "pedtools"; a ribd case is "pedtools", whose
## library holds ribd), kind ("computation" or "drawing"), loads (packages
## loaded before the timed call, so that no timed call includes loading one),
## prepare(p) (builds the inputs, not timed) and call(x) (the timed call).
## Needs tools/timing/comparisonFormats.R (recodeSex()) and
## tools/timing/measure.R (withSeed()) sourced first.

## recodeSex() and withSeed() come from the files sourced first, which lintr
## cannot see.
# nolint start: object_usage_linter.

## pedtools' constructor: unknown parents as 0, sex 1 male, 2 female, 0
## unknown (pedtools has no hermaphrodite code). A pedigree that is not
## connected comes back as a pedList, one ped per family tree, as a user who
## calls ped() gets it.
toPedtools <- function(p) {
  pedtools::ped(
    id = p$id,
    fid = ifelse(is.na(p$sire), "0", p$sire),
    mid = ifelse(is.na(p$dam), "0", p$dam),
    sex = recodeSex(p$sex, c(M = 1L, F = 2L, U = 0L, H = 0L))
  )
}

## The five probands: the speed vignette's (timingInputs() in
## tools/timing/timingCases.R): five animals with a known sire, sampled with
## seed 7.
ptProbands <- function(p) {
  withSire <- p$id[!is.na(p$sire)]
  withSeed(7L, {
    if (length(withSire) > 5L) sample(withSire, 5L) else withSire
  })
}
# nolint end

## The largest family tree (connected component) of p, as pedkindraw's
## findPedigreeNumber() numbers them, ties to the lowest number; its rows in
## p's order. The drawing cases draw this one tree in both packages.
largestTree <- function(p) {
  fam <- pedkindraw::findPedigreeNumber(p$id, p$sire, p$dam)
  counts <- table(fam)
  keep <- as.integer(names(counts)[which.max(counts)])
  p[!is.na(fam) & fam == keep, c("id", "sire", "dam", "sex"), drop = FALSE]
}

## A drawing case's input for pedtools: the largest ped of the pedList ped()
## returns, found without pedkindraw, so that a pedtools child loads no
## pedkindraw (renv's library holds an older one). ptAgreement.R checks that
## its animals are largestTree()'s.
largestTreePed <- function(p) {
  x <- toPedtools(p)
  if (pedtools::is.ped(x)) {
    return(x)
  }
  x[[which.max(pedtools::pedsize(x))]]
}

ptCase <- function(id, computation, package, prepare, call,
                   kind = "computation", loads = character()) {
  list(
    id = id, computation = computation, package = package, kind = kind,
    loads = loads, prepare = prepare, call = call
  )
}

## The PNG page pedtools draws on: 3000 by 2000 pixels at 300 per inch, 10
## by 6.7 inches; pedkindraw's savePedigreeDiagram() default is the widget's
## 10 inches wide at 300 per inch (3000 pixels), its height the widget's.
pedtoolsPng <- function(x, file) {
  grDevices::png(file, width = 3000L, height = 2000L, res = 300L)
  on.exit(grDevices::dev.off())
  graphics::plot(x)
  file
}

ptCases <- function() {
  build <- "Build a pedigree object"
  kin <- "Kinship, autosomal"
  kinSparse <- "Kinship, autosomal, sparse"
  kinX <- "Kinship, X chromosome"
  depth <- "Generation depth"
  family <- "Family trees"
  founders <- "Founders"
  ancestors <- "Probands and their ancestors"
  descendants <- "Probands and their descendants"
  offspring <- "Offspring of the probands"
  remove <- "Remove the probands"
  layout <- "Layout of the largest family tree"
  png <- "Largest family tree to a PNG file"
  withProbands <- function(p) list(p = p, probands = ptProbands(p))
  withPedtools <- function(p) {
    list(x = toPedtools(p), probands = ptProbands(p))
  }
  list(
    ptCase(
      "pt_ped", build, "pedtools", function(p) p, function(p) toPedtools(p)
    ),
    ptCase(
      "pkd_kin", kin, "pedkindraw", function(p) p,
      function(x) {
        g <- pedkindraw::findGeneration(x$id, x$sire, x$dam)
        pedkindraw::kinship(x$id, x$sire, x$dam, g)
      }
    ),
    ptCase(
      "pt_kin", kin, "pedtools", function(p) toPedtools(p),
      function(x) ribd::kinship(x),
      loads = "ribd"
    ),
    ptCase(
      "pkd_kin_sparse", kinSparse, "pedkindraw", function(p) p,
      function(x) {
        g <- pedkindraw::findGeneration(x$id, x$sire, x$dam)
        pedkindraw::kinship(x$id, x$sire, x$dam, g, sparse = TRUE)
      }
    ),
    ptCase(
      "pkd_kinX", kinX, "pedkindraw", function(p) p,
      function(x) {
        g <- pedkindraw::findGeneration(x$id, x$sire, x$dam)
        pedkindraw::kinship(x$id, x$sire, x$dam, g,
          chrtype = "x", sex = x$sex
        )
      }
    ),
    ptCase(
      "pt_kinX", kinX, "pedtools", function(p) toPedtools(p),
      function(x) ribd::kinship(x, Xchrom = TRUE),
      loads = "ribd"
    ),
    ptCase(
      "pkd_gen", depth, "pedkindraw", function(p) p,
      function(x) pedkindraw::findGeneration(x$id, x$sire, x$dam)
    ),
    ptCase(
      "pt_depth", depth, "pedtools", function(p) toPedtools(p),
      function(x) pedtools::generations(x, what = "depth")
    ),
    ptCase(
      "pkd_fam", family, "pedkindraw", function(p) p,
      function(x) pedkindraw::findPedigreeNumber(x$id, x$sire, x$dam)
    ),
    ptCase(
      "pt_fam", family, "pedtools",
      function(p) {
        list(
          id = p$id, fid = ifelse(is.na(p$sire), "0", p$sire),
          mid = ifelse(is.na(p$dam), "0", p$dam)
        )
      },
      function(x) pedtools::connectedComponents(x$id, x$fid, x$mid)
    ),
    ptCase(
      "pkd_founders", founders, "pedkindraw", function(p) p,
      function(x) pedkindraw::getFounders(x)
    ),
    ptCase(
      "pt_founders", founders, "pedtools", function(p) toPedtools(p),
      function(x) pedtools::founders(x)
    ),
    ptCase(
      "pkd_anc", ancestors, "pedkindraw", withProbands,
      function(x) pedkindraw::trimPedigree(x$p, x$probands)
    ),
    ptCase(
      "pt_anc", ancestors, "pedtools", withPedtools,
      function(x) pedtools::ancestors(x$x, x$probands, inclusive = TRUE)
    ),
    ptCase(
      "pkd_desc", descendants, "pedkindraw", withProbands,
      function(x) pedkindraw::getDescendantPedigree(x$p, x$probands)
    ),
    ptCase(
      "pt_desc", descendants, "pedtools", withPedtools,
      function(x) pedtools::descendants(x$x, x$probands, inclusive = TRUE)
    ),
    ptCase(
      "pkd_offspring", offspring, "pedkindraw", withProbands,
      function(x) pedkindraw::getOffspring(x$p, x$probands)
    ),
    ptCase(
      "pt_offspring", offspring, "pedtools", withPedtools,
      function(x) {
        unique(unlist(lapply(x$probands, function(i) {
          pedtools::children(x$x, i)
        })))
      }
    ),
    ptCase(
      "pkd_remove", remove, "pedkindraw", withProbands,
      function(x) pedkindraw::removeAnimals(x$p, x$probands)
    ),
    ptCase(
      "pt_remove", remove, "pedtools", withPedtools,
      function(x) {
        pedtools::removeIndividuals(x$x, x$probands,
          remove = "exact", verbose = FALSE
        )
      }
    ),
    ptCase(
      "pkd_layout", layout, "pedkindraw",
      function(p) {
        tree <- largestTree(p)
        tree$gen <- pedkindraw::findGeneration(tree$id, tree$sire, tree$dam)
        tree
      },
      function(x) pedkindraw::makePedigreeMatingLayout(x),
      kind = "drawing", loads = "visNetwork"
    ),
    ptCase(
      "pt_layout", layout, "pedtools", function(p) largestTreePed(p),
      function(x) pedtools::.pedAlignment(x),
      kind = "drawing", loads = "kinship2"
    ),
    ptCase(
      "pkd_png", png, "pedkindraw",
      function(p) {
        list(tree = largestTree(p), file = tempfile(fileext = ".png"))
      },
      function(x) {
        tree <- x$tree
        tree$gen <- pedkindraw::findGeneration(tree$id, tree$sire, tree$dam)
        layout <- pedkindraw::makePedigreeMatingLayout(tree)
        pedkindraw::savePedigreeDiagram(
          pedkindraw::drawPedigreeDiagram(layout), x$file
        )
      },
      kind = "drawing", loads = c("visNetwork", "htmlwidgets", "chromote")
    ),
    ptCase(
      "pt_png", png, "pedtools",
      function(p) {
        list(tree = largestTreePed(p), file = tempfile(fileext = ".png"))
      },
      function(x) pedtoolsPng(x$tree, x$file),
      kind = "drawing", loads = "kinship2"
    )
  )
}
